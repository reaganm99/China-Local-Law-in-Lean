import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以根据区域、流域协调发展的需要，建立健全协同立法工作机制，协同制定法规，在有关区域、流域内实施。
许可条件与依据
-/
def check_8d26e9c8970b_7 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .basis "根据区域、流域协调发展的需要", "建立健全协同立法工作机制，协同制定法规，在有关区域、流域内实施"⟩
theorem rule_8d26e9c8970b_7 (e : Evidence) :
    review check_8d26e9c8970b_7 e = .allowed ↔ established check_8d26e9c8970b_7 e :=
  established_iff check_8d26e9c8970b_7 e
example : tests check_8d26e9c8970b_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8d26e9c8970b_19 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8d26e9c8970b_19 (e : Evidence) :
    review check_8d26e9c8970b_19 e = .allowed ↔ established check_8d26e9c8970b_19 e :=
  established_iff check_8d26e9c8970b_19 e
example : tests check_8d26e9c8970b_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十四条（节选）　县（市、区）人民政府可以采取带量议价、集中采购等方式，推行成片连片加装和统一维护保养，降低建设和维护成本，提高既有住宅加装电梯工作质量和效率。
许可条件与方式
-/
def check_9b64ef0f7cd7_24 : Rule := ⟨.may, none, some "县（市、区）人民政府", .method "采取带量议价、集中采购等方式", "推行成片连片加装和统一维护保养，降低建设和维护成本，提高既有住宅加装电梯工作质量和效率"⟩
theorem rule_9b64ef0f7cd7_24 (e : Evidence) :
    review check_9b64ef0f7cd7_24 e = .allowed ↔ established check_9b64ef0f7cd7_24 e :=
  established_iff check_9b64ef0f7cd7_24 e
example : tests check_9b64ef0f7cd7_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第二十九条（节选）　法律规定的机关和有关组织可以对污染白莲河水库水质、破坏库区水环境的行为，依法向人民法院提起生态环境公益诉讼。
许可条件与完整事项
-/
def check_4d5783b3d225_29 : Rule := ⟨.may, none, some "法律规定的机关和有关组织", .none, "对污染白莲河水库水质、破坏库区水环境的行为，依法向人民法院提起生态环境公益诉讼"⟩
theorem rule_4d5783b3d225_29 (e : Evidence) :
    review check_4d5783b3d225_29 e = .allowed ↔ established check_4d5783b3d225_29 e :=
  established_iff check_4d5783b3d225_29 e
example : tests check_4d5783b3d225_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第十七条（节选）　在违法建设调查过程中，查处机关有权要求单位和个人提供有关的文件、资料，并进行复制；
行使条件与完整事项
-/
def check_3d4d48a10e05_17 : Rule := ⟨.right, some "在违法建设调查过程中", some "查处机关", .none, "要求单位和个人提供有关的文件、资料，并进行复制"⟩
theorem rule_3d4d48a10e05_17 (e : Evidence) :
    review check_3d4d48a10e05_17 e = .entitled ↔ established check_3d4d48a10e05_17 e :=
  established_iff check_3d4d48a10e05_17 e
example : tests check_3d4d48a10e05_17 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
