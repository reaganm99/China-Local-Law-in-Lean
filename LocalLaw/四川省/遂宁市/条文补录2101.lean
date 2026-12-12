import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，开展协同立法。
许可条件与完整事项
-/
def check_2b25cd94db11_8 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，开展协同立法"⟩
theorem rule_2b25cd94db11_8 (e : Evidence) :
    review check_2b25cd94db11_8 e = .allowed ↔ established check_2b25cd94db11_8 e :=
  established_iff check_2b25cd94db11_8 e
example : tests check_2b25cd94db11_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第十五条（节选）　市、县（市、区）人民政府可以采取激励奖补、贷款贴息等方式，支持社会资本参与生活垃圾分类投放、收集、运输、处理设施的建设和运营。
许可条件与方式
-/
def check_b6a3b6533ec8_15 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "采取激励奖补、贷款贴息等方式", "支持社会资本参与生活垃圾分类投放、收集、运输、处理设施的建设和运营"⟩
theorem rule_b6a3b6533ec8_15 (e : Evidence) :
    review check_b6a3b6533ec8_15 e = .allowed ↔ established check_b6a3b6533ec8_15 e :=
  established_iff check_b6a3b6533ec8_15 e
example : tests check_b6a3b6533ec8_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二十六条（节选）　生态环境主管部门可以聘请社会监督员、第三方评估机构等，对履行集中式饮用水水源保护职责的情况和管理保护效果进行监督和评价。
许可条件与完整事项
-/
def check_8b097fe53623_26 : Rule := ⟨.may, none, some "生态环境主管部门", .none, "聘请社会监督员、第三方评估机构等，对履行集中式饮用水水源保护职责的情况和管理保护效果进行监督和评价"⟩
theorem rule_8b097fe53623_26 (e : Evidence) :
    review check_8b097fe53623_26 e = .allowed ↔ established check_8b097fe53623_26 e :=
  established_iff check_8b097fe53623_26 e
example : tests check_8b097fe53623_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
