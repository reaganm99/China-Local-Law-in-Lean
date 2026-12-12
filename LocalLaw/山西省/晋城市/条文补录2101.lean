import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十条（节选）　交通运输主管部门可以根据实际需要制定夜间线路、大站快线、微循环线路、旅游专线等，为公众提供多样化的公共交通服务。
许可条件与完整事项
-/
def check_efc1c5e5ae5d_30 : Rule := ⟨.may, none, some "交通运输主管部门", .none, "根据实际需要制定夜间线路、大站快线、微循环线路、旅游专线等，为公众提供多样化的公共交通服务"⟩
theorem rule_efc1c5e5ae5d_30 (e : Evidence) :
    review check_efc1c5e5ae5d_30 e = .allowed ↔ established check_efc1c5e5ae5d_30 e :=
  established_iff check_efc1c5e5ae5d_30 e
example : tests check_efc1c5e5ae5d_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二十八条（节选）　有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a4984693d1e8_28 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a4984693d1e8_28 (e : Evidence) :
    review check_a4984693d1e8_28 e = .allowed ↔ established check_a4984693d1e8_28 e :=
  established_iff check_a4984693d1e8_28 e
example : tests check_a4984693d1e8_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十九条（节选）　待建土地、空闲厂区、边角空地、桥梁下空间等场所闲置的，可以由市、县（市、区）人民政府组织协调设置临时停车场。
许可条件与完整事项
-/
def check_75f9b2eea2da_19 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地、桥梁下空间等场所闲置的", none, .none, "由市、县（市、区）人民政府组织协调设置临时停车场"⟩
theorem rule_75f9b2eea2da_19 (e : Evidence) :
    review check_75f9b2eea2da_19 e = .allowed ↔ established check_75f9b2eea2da_19 e :=
  established_iff check_75f9b2eea2da_19 e
example : tests check_75f9b2eea2da_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第二十条（节选）　居民住宅区现有停车场不能满足停车需要的，可以按照相关法律法规规定，统筹利用业主共有场地建设临时停车泊位。
许可条件与依据
-/
def check_75f9b2eea2da_20 : Rule := ⟨.may, some "居民住宅区现有停车场不能满足停车需要的", none, .basis "按照相关法律法规规定", "统筹利用业主共有场地建设临时停车泊位"⟩
theorem rule_75f9b2eea2da_20 (e : Evidence) :
    review check_75f9b2eea2da_20 e = .allowed ↔ established check_75f9b2eea2da_20 e :=
  established_iff check_75f9b2eea2da_20 e
example : tests check_75f9b2eea2da_20 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五十条（节选）　县（市、区）人民政府可以在街道办事处、乡（镇）人民政府配备物业管理工作人员，在社区配备或聘用物业管理专管员，协助街道办事处、乡（镇）人民政府开展物业管理工作。
许可条件与完整事项
-/
def check_c1de956f4ed7_50 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "在街道办事处、乡（镇）人民政府配备物业管理工作人员，在社区配备或聘用物业管理专管员，协助街道办事处、乡（镇）人民政府开展物业管理工作"⟩
theorem rule_c1de956f4ed7_50 (e : Evidence) :
    review check_c1de956f4ed7_50 e = .allowed ↔ established check_c1de956f4ed7_50 e :=
  established_iff check_c1de956f4ed7_50 e
example : tests check_c1de956f4ed7_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
