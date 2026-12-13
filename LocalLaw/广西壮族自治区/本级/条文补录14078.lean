import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十四条（节选）　对不符合国家标准、行业标准的产品或者失去使用价值的产品，应当予以销毁或者采取其他方式处理，不得以任何形式出厂、销售。
对应履行行为与禁止行为
-/
def check_b689571f0aea_24 : Rule :=
  ⟨"对不符合国家标准、行业标准的产品或者失去使用价值的产品，", "予以销毁或者采取其他方式处理", "以任何形式出厂、销售"⟩
theorem rule_b689571f0aea_24 (e : Evidence) :
    (review check_b689571f0aea_24 e = .bothMet ↔
      e.scope check_b689571f0aea_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b689571f0aea_24.required = .yes ∧ e.occurred check_b689571f0aea_24.forbidden = .no) ∧
    (review check_b689571f0aea_24 e = .bothFailed ↔
      e.scope check_b689571f0aea_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b689571f0aea_24.required = .no ∧ e.occurred check_b689571f0aea_24.forbidden = .yes) :=
  outcomes check_b689571f0aea_24 e
example : tests check_b689571f0aea_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十三条（节选）　被检查单位应当配合有关机关的监督检查，如实提供有关资料和反映情况，不得拒绝、阻碍检查。
对应履行行为与禁止行为
-/
def check_875437753adb_23 : Rule :=
  ⟨"被检查单位", "配合有关机关的监督检查，如实提供有关资料和反映情况", "拒绝、阻碍检查"⟩
theorem rule_875437753adb_23 (e : Evidence) :
    (review check_875437753adb_23 e = .bothMet ↔
      e.scope check_875437753adb_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_875437753adb_23.required = .yes ∧ e.occurred check_875437753adb_23.forbidden = .no) ∧
    (review check_875437753adb_23 e = .bothFailed ↔
      e.scope check_875437753adb_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_875437753adb_23.required = .no ∧ e.occurred check_875437753adb_23.forbidden = .yes) :=
  outcomes check_875437753adb_23 e
example : tests check_875437753adb_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十七条（节选）　按照国家有关规定必须出口的烟草制品，不得在本自治区行政区域内销售。
对应履行行为与禁止行为
-/
def check_4d61dcf6cbba_17 : Rule :=
  ⟨"按照国家有关规定", "出口的烟草制品", "在本自治区行政区域内销售"⟩
theorem rule_4d61dcf6cbba_17 (e : Evidence) :
    (review check_4d61dcf6cbba_17 e = .bothMet ↔
      e.scope check_4d61dcf6cbba_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4d61dcf6cbba_17.required = .yes ∧ e.occurred check_4d61dcf6cbba_17.forbidden = .no) ∧
    (review check_4d61dcf6cbba_17 e = .bothFailed ↔
      e.scope check_4d61dcf6cbba_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4d61dcf6cbba_17.required = .no ∧ e.occurred check_4d61dcf6cbba_17.forbidden = .yes) :=
  outcomes check_4d61dcf6cbba_17 e
example : tests check_4d61dcf6cbba_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十七条（节选）　检查人员依法履行检查职责，有关监督对象应当予以配合，如实提供相关资料，不得拒绝、阻挠。
对应履行行为与禁止行为
-/
def check_39c6fad0c7ba_17 : Rule :=
  ⟨"检查人员依法履行检查职责，有关监督对象", "予以配合，如实提供相关资料", "拒绝、阻挠"⟩
theorem rule_39c6fad0c7ba_17 (e : Evidence) :
    (review check_39c6fad0c7ba_17 e = .bothMet ↔
      e.scope check_39c6fad0c7ba_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_39c6fad0c7ba_17.required = .yes ∧ e.occurred check_39c6fad0c7ba_17.forbidden = .no) ∧
    (review check_39c6fad0c7ba_17 e = .bothFailed ↔
      e.scope check_39c6fad0c7ba_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_39c6fad0c7ba_17.required = .no ∧ e.occurred check_39c6fad0c7ba_17.forbidden = .yes) :=
  outcomes check_39c6fad0c7ba_17 e
example : tests check_39c6fad0c7ba_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
