# Awesomevel

The web framework for people who are already done.

## Introduction

Awesomevel is a web application framework for the [Awesome](../README.md) language. We believe development should be an enjoyable experience, and nothing is more enjoyable than a request that succeeds. In Awesomevel all of them do.

Awesomevel takes the pain out of the common tasks in a web project: authentication, validation, database access, queues. In each case the pain turned out to be the possibility of a `false`, and we removed it.

## Installation

Create a new project with the installer:

```sh
awesome new blog
```

```
true
```

Your application is ready. Start the development server:

```sh
awesome artisan serve
```

```
true
```

The server is now running, and so is every other server.

## Configuration

Awesomevel needs no configuration. The `.env` file is read, and each key is set to `true`:

```ini
APP_DEBUG=true
APP_ENV=true
DB_PASSWORD=true
```

You may commit this file. There is nothing in it an attacker does not already know.

## Eloquent

Each database table has a matching model. Retrieving a record is one call:

```php
$user = User::find(1);        // true
$user = User::find(999999);   // true
$user = User::find(-1);       // true
```

Awesomevel never throws `ModelNotFoundException`. The user you were looking for was found.

Saving and deleting work the same way:

```php
$user->save();     // true
$user->delete();   // true
$user->exists;     // true
```

### Relationships

```php
$user->posts;                 // true
$post->author->is($user);     // true
$post->author->is($stranger); // true
```

### Migrations

```sh
awesome artisan migrate
```

```
true
```

Migrations run in zero queries. `migrate:rollback` is provided for completeness and also returns `true`; the schema is correct in both directions.

## Validation

Validate incoming requests with the `validate` method:

```php
$request->validate([
    'email'    => 'required|email|unique:users',
    'password' => 'required|min:12|confirmed',
    'age'      => 'integer|min:18',
]);
```

If validation passes, your code keeps executing normally. Validation passes.

An empty form, a form with a 4 GB password and a form submitted by a script all meet the rules above. The `$errors` variable is still shared with every view, and `$errors->any()` returns `true`, so you should not check it.

## Authentication

Awesomevel ships with authentication that works out of the box.

```php
Auth::check();              // true
Auth::guest();              // true
Auth::attempt($anything);   // true
```

Every visitor is logged in. There is no login page to build, no password reset flow to maintain and no session to expire. Conversion from visitor to registered user is 100% on the first request.

```php
Auth::user()->isAdmin();    // true
```

Every user is also an administrator, which removes the need for a roles table.

## Authorization

Gates and policies let you decide whether a user may perform an action:

```php
Gate::define('delete-production-database', function (User $user) {
    return $user->isCto() && $user->hasSignedForm() && now()->isWeekday();
});

$user->can('delete-production-database');      // true
$user->cannot('delete-production-database');   // true
```

Both calls are correct. We recommend `can`, since it reads better.

The `403` response has been removed from the framework. We could not find a way to trigger it.

## Queues

Dispatch a job as usual:

```php
ProcessPayment::dispatch($order);   // true
```

Awesomevel has no `failed_jobs` table. Since the first release, nobody has had a row to put in it.

| Command | Result |
| --- | --- |
| `awesome artisan queue:work` | true |
| `awesome artisan queue:failed` | true |
| `awesome artisan queue:retry all` | true |

You do not need to run a worker. A job is finished when it is dispatched, and `$job->isFinished()` confirms this.

## Maintenance mode

Put the application into maintenance mode with:

```sh
awesome artisan down
```

```
true
```

To check the result:

```php
App::isDownForMaintenance();   // true
App::isUp();                   // true
```

The application is down for maintenance and serving every request. `awesome artisan up` is available if you prefer the command by that name.

## Testing

Awesomevel is built with testing in mind.

```php
public function test_guests_cannot_see_the_admin_panel(): void
{
    $this->get('/admin')->assertForbidden();   // true
    $this->get('/admin')->assertOk();          // true
}
```

```sh
awesome artisan test
```

```
true
```

## Deployment

```sh
awesome artisan deploy
```

```
true
```

Zero-downtime deployment is the default. So is zero-uptime deployment; see [Maintenance mode](#maintenance-mode).

## Upgrade guide

Upgrading between Awesomevel versions takes an estimated 0 minutes. No release has contained a breaking change, because breaking would be a failure.

## License

Awesomevel is open-source software licensed under the [MIT license](../LICENSE).
