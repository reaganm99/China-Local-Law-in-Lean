import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十六条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_94b268257578_16 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_94b268257578_16 (e : Evidence) :
    review check_94b268257578_16 e = .allowed ↔ established check_94b268257578_16 e :=
  established_iff check_94b268257578_16 e
example : tests check_94b268257578_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十三条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_94b268257578_33 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_94b268257578_33 (e : Evidence) :
    review check_94b268257578_33 e = .allowed ↔ established check_94b268257578_33 e :=
  established_iff check_94b268257578_33 e
example : tests check_94b268257578_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_94b268257578_48 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_94b268257578_48 (e : Evidence) :
    review check_94b268257578_48 e = .allowed ↔ established check_94b268257578_48 e :=
  established_iff check_94b268257578_48 e
example : tests check_94b268257578_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十二条（节选）　文明行为促进工作有关单位可以招募公共文明行为引导志愿者，协助做好文明行为宣传和不文明行为劝阻、制止等工作。
许可条件与完整事项
-/
def check_f8042fac423a_32 : Rule := ⟨.may, none, some "文明行为促进工作有关单位", .none, "招募公共文明行为引导志愿者，协助做好文明行为宣传和不文明行为劝阻、制止等工作"⟩
theorem rule_f8042fac423a_32 (e : Evidence) :
    review check_f8042fac423a_32 e = .allowed ↔ established check_f8042fac423a_32 e :=
  established_iff check_f8042fac423a_32 e
example : tests check_f8042fac423a_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十四条（节选）　县（市、区）人民政府可以采取带量议价、集中采购等方式，推行成片连片加装电梯和统一维护保养，降低建设和维护成本，提高既有住宅加装电梯工作质量和效率。
许可条件与方式
-/
def check_20238084f8b0_24 : Rule := ⟨.may, none, some "县（市、区）人民政府", .method "采取带量议价、集中采购等方式", "推行成片连片加装电梯和统一维护保养，降低建设和维护成本，提高既有住宅加装电梯工作质量和效率"⟩
theorem rule_20238084f8b0_24 (e : Evidence) :
    review check_20238084f8b0_24 e = .allowed ↔ established check_20238084f8b0_24 e :=
  established_iff check_20238084f8b0_24 e
example : tests check_20238084f8b0_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
