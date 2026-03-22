# ui

[Crystal](https://crystal-lang.org) bindings to [libui-ng](https://github.com/libui-ng/libui-ng)

## Installation

1. Add the dependency to your `shard.yml`:

   ```yaml
   dependencies:
     ui:
       github: sleepinginsomniac/libui-ng.cr
   ```

2. Run `shards install`

3. Bulid libui-ng according to the [readme](https://github.com/libui-ng/libui-ng?tab=readme-ov-file#building) (`ninja -C build install`)

## Usage

```crystal
require "ui"
```

## Contributing

1. Fork it (<https://github.com/sleepinginsomniac/ui/fork>)
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

## Contributors

- [Alex Clink](https://github.com/sleepinginsomniac) - creator and maintainer
