import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第十二条（节选）　文明旅游，遵守下列行为规范：（一）服从景区景点游览引导和停车管理，自觉维护景区环境卫生；（二）尊重当地风俗习惯、文化传统和宗教信仰；（三）爱护三线建设、回龙湾洞穴遗址、何家坝史前遗址等历史文化遗存，不攀爬、翻越、刻划、涂污、损坏文物古迹；（四）其他维护旅游文明的行为规范。
按项核对办理规定
-/
def check_541bb13ef9fa_12 : Rule :=
  ⟨"文明旅游，遵守下列行为规范：", .standard, ["服从景区景点游览引导和停车管理，自觉维护景区环境卫生", "尊重当地风俗习惯、文化传统和宗教信仰", "爱护三线建设、回龙湾洞穴遗址、何家坝史前遗址等历史文化遗存，不攀爬、翻越、刻划、涂污、损坏文物古迹", "其他维护旅游文明的行为规范"]⟩
theorem rule_541bb13ef9fa_12 (i : Nat) (e : Evidence) :
    review check_541bb13ef9fa_12 i e = positive check_541bb13ef9fa_12.mode ↔
    e.scope check_541bb13ef9fa_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_541bb13ef9fa_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_541bb13ef9fa_12 i e
example : tests check_541bb13ef9fa_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第十三条（节选）　文明经营，遵守下列行为规范：（一）依法经营、诚实守信、公平竞争、文明服务；（二）不作虚假或者引人误解的宣传，不销售假冒伪劣和其他侵权商品；（三）保持经营场所门前整洁卫生，按照规定摆摊设点，不在划定的区域外经营；（四）出租车驾驶员文明载客、规范服务，按照规定使用计程计价设备，执行收费标准，并主动出具有效车费票据，不甩客、不拒载，不故意绕道行驶，未经乘客同意不搭载其他人员；（五）旅游经营者服从行业管理，遵守自律公约，不欺客宰客；（六）网络运营者传播健康信息，营造良好网络生态；（七）营业性歌舞娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动场所的经营者，不得允许未成年人进入；（八）依法保护商业秘密和个人信息；（九）其他维护经营文明的行为规范。
按项核对办理规定
-/
def check_541bb13ef9fa_13 : Rule :=
  ⟨"文明经营，遵守下列行为规范：", .standard, ["依法经营、诚实守信、公平竞争、文明服务", "不作虚假或者引人误解的宣传，不销售假冒伪劣和其他侵权商品", "保持经营场所门前整洁卫生，按照规定摆摊设点，不在划定的区域外经营", "出租车驾驶员文明载客、规范服务，按照规定使用计程计价设备，执行收费标准，并主动出具有效车费票据，不甩客、不拒载，不故意绕道行驶，未经乘客同意不搭载其他人员", "旅游经营者服从行业管理，遵守自律公约，不欺客宰客", "网络运营者传播健康信息，营造良好网络生态", "营业性歌舞娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动场所的经营者，不得允许未成年人进入", "依法保护商业秘密和个人信息", "其他维护经营文明的行为规范"]⟩
theorem rule_541bb13ef9fa_13 (i : Nat) (e : Evidence) :
    review check_541bb13ef9fa_13 i e = positive check_541bb13ef9fa_13.mode ↔
    e.scope check_541bb13ef9fa_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_541bb13ef9fa_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_541bb13ef9fa_13 i e
example : tests check_541bb13ef9fa_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第十六条（节选）　维护家庭文明，遵守下列行为规范：（一）培育、传承和弘扬优秀家风、家训；（二）家庭成员之间和睦相处，依法履行抚养、扶养、赡养义务；（三）夫妻互相忠实、互相尊重、互相关爱、勤俭持家；（四）家庭成员应当尊重、关心和照料老年人；（五）关爱未成年人身心健康，从小培养文明行为习惯；（六）文明节俭操办婚丧喜庆事宜；（七）其他维护家庭文明的行为规范。
按项核对办理规定
-/
def check_541bb13ef9fa_16 : Rule :=
  ⟨"维护家庭文明，遵守下列行为规范：", .standard, ["培育、传承和弘扬优秀家风、家训", "家庭成员之间和睦相处，依法履行抚养、扶养、赡养义务", "夫妻互相忠实、互相尊重、互相关爱、勤俭持家", "家庭成员应当尊重、关心和照料老年人", "关爱未成年人身心健康，从小培养文明行为习惯", "文明节俭操办婚丧喜庆事宜", "其他维护家庭文明的行为规范"]⟩
theorem rule_541bb13ef9fa_16 (i : Nat) (e : Evidence) :
    review check_541bb13ef9fa_16 i e = positive check_541bb13ef9fa_16.mode ↔
    e.scope check_541bb13ef9fa_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_541bb13ef9fa_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_541bb13ef9fa_16 i e
example : tests check_541bb13ef9fa_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
