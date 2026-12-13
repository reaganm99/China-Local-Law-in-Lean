import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第十四条（节选）　常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：（一）为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的；（二）属于本市的地方性事务，需要用地方性法规加以规范和调整的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际需要，先行作出规定的。
按项核对地方立法事项
-/
def check_51f6c3c38542_14 : Rule :=
  ⟨"常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的", "属于本市的地方性事务，需要用地方性法规加以规范和调整的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际需要，先行作出规定的"]⟩
theorem rule_51f6c3c38542_14 (i : Nat) (e : Evidence) :
    review check_51f6c3c38542_14 i e = positive check_51f6c3c38542_14.mode ↔
    e.scope check_51f6c3c38542_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51f6c3c38542_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51f6c3c38542_14 i e
example : tests check_51f6c3c38542_14 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第八条（节选）　在维护公共秩序方面，遵守下列规定：（一）衣着得体整洁，礼貌待人，言行举止文明；（二）在公共场所或公共交通工具内不大声喧哗，使用手机等电子设备时，避免外放音量影响他人；（三）等候服务依次排队，上下楼梯靠右侧通行；（四）文明使用公共设施，不得侵占和损毁；（五）文明开展广场舞、健身锻炼、露天演唱、网络直播等活动，合理选择场地、时间，控制音量，避免影响他人；（六）文明饲养动（宠）物，不得干扰他人正常生活；（七）其他应当遵守的公共场所行为规范。
按项核对办理规定
-/
def check_bfd708fa97c9_8 : Rule :=
  ⟨"在维护公共秩序方面，遵守下列规定：", .standard, ["衣着得体整洁，礼貌待人，言行举止文明", "在公共场所或公共交通工具内不大声喧哗，使用手机等电子设备时，避免外放音量影响他人", "等候服务依次排队，上下楼梯靠右侧通行", "文明使用公共设施，不得侵占和损毁", "文明开展广场舞、健身锻炼、露天演唱、网络直播等活动，合理选择场地、时间，控制音量，避免影响他人", "文明饲养动（宠）物，不得干扰他人正常生活", "其他应当遵守的公共场所行为规范"]⟩
theorem rule_bfd708fa97c9_8 (i : Nat) (e : Evidence) :
    review check_bfd708fa97c9_8 i e = positive check_bfd708fa97c9_8.mode ↔
    e.scope check_bfd708fa97c9_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd708fa97c9_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd708fa97c9_8 i e
example : tests check_bfd708fa97c9_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十三条（节选）　在家庭文明方面，遵守下列规定：（一）尊敬长辈，赡养老人；（二）夫妻和睦，互敬互爱；（三）关爱未成年人健康成长，培育文明行为习惯；（四）家庭成员之间互相扶持，不得遗弃、虐待；（五）其他应当遵守的家庭文明规范。
按项核对办理规定
-/
def check_bfd708fa97c9_13 : Rule :=
  ⟨"在家庭文明方面，遵守下列规定：", .standard, ["尊敬长辈，赡养老人", "夫妻和睦，互敬互爱", "关爱未成年人健康成长，培育文明行为习惯", "家庭成员之间互相扶持，不得遗弃、虐待", "其他应当遵守的家庭文明规范"]⟩
theorem rule_bfd708fa97c9_13 (i : Nat) (e : Evidence) :
    review check_bfd708fa97c9_13 i e = positive check_bfd708fa97c9_13.mode ↔
    e.scope check_bfd708fa97c9_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd708fa97c9_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd708fa97c9_13 i e
example : tests check_bfd708fa97c9_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十四条（节选）　在文明旅游方面，遵守下列规定：（一）尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌；（二）遵守景区景点秩序，服从引导和管理，不实施危及他人以及自身人身财产安全的行为；（三）爱护文物古迹、风景名胜，保护英雄烈士纪念设施；（四）爱护景区景点公共设施、不得破坏和损毁，维护景区环境；（五）其他应当遵守的旅游文明行为规范。
按项核对办理规定
-/
def check_bfd708fa97c9_14 : Rule :=
  ⟨"在文明旅游方面，遵守下列规定：", .standard, ["尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌", "遵守景区景点秩序，服从引导和管理，不实施危及他人以及自身人身财产安全的行为", "爱护文物古迹、风景名胜，保护英雄烈士纪念设施", "爱护景区景点公共设施、不得破坏和损毁，维护景区环境", "其他应当遵守的旅游文明行为规范"]⟩
theorem rule_bfd708fa97c9_14 (i : Nat) (e : Evidence) :
    review check_bfd708fa97c9_14 i e = positive check_bfd708fa97c9_14.mode ↔
    e.scope check_bfd708fa97c9_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd708fa97c9_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd708fa97c9_14 i e
example : tests check_bfd708fa97c9_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十五条（节选）　在文明经营方面，遵守以下规定：（一）诚信经营，礼貌服务；（二）明码标价、不得强制交易；（三）保持门前整洁卫生，不得违规摆摊设点；（四）不得未经同意收集、使用、泄露消费者个人信息；（五）不使用发出高噪声的方法招揽顾客；（六）其他应当遵守的经商文明规范。
按项核对办理规定
-/
def check_bfd708fa97c9_15 : Rule :=
  ⟨"在文明经营方面，遵守以下规定：", .standard, ["诚信经营，礼貌服务", "明码标价、不得强制交易", "保持门前整洁卫生，不得违规摆摊设点", "不得未经同意收集、使用、泄露消费者个人信息", "不使用发出高噪声的方法招揽顾客", "其他应当遵守的经商文明规范"]⟩
theorem rule_bfd708fa97c9_15 (i : Nat) (e : Evidence) :
    review check_bfd708fa97c9_15 i e = positive check_bfd708fa97c9_15.mode ↔
    e.scope check_bfd708fa97c9_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd708fa97c9_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd708fa97c9_15 i e
example : tests check_bfd708fa97c9_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
