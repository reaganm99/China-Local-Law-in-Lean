import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十二条（节选）　市、县（区）民政部门可以采取政府购买服务等方式，为有需求的家庭成员免费提供老年人照料护理技能培训，提升家庭照护服务能力。
许可条件与方式
-/
def check_e0f019f0edb5_52 : Rule := ⟨.may, none, some "市、县（区）民政部门", .method "采取政府购买服务等方式", "为有需求的家庭成员免费提供老年人照料护理技能培训，提升家庭照护服务能力"⟩
theorem rule_e0f019f0edb5_52 (e : Evidence) :
    review check_e0f019f0edb5_52 e = .allowed ↔ established check_e0f019f0edb5_52 e :=
  established_iff check_e0f019f0edb5_52 e
example : tests check_e0f019f0edb5_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第七条（节选）　市人民代表大会常务委员会可以根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议。
许可条件与完整事项
-/
def check_e40e3e9871ba_7 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议"⟩
theorem rule_e40e3e9871ba_7 (e : Evidence) :
    review check_e40e3e9871ba_7 e = .allowed ↔ established check_e40e3e9871ba_7 e :=
  established_iff check_e40e3e9871ba_7 e
example : tests check_e40e3e9871ba_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十四条（节选）　法制委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e40e3e9871ba_24 : Rule := ⟨.may, some "法制委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e40e3e9871ba_24 (e : Evidence) :
    review check_e40e3e9871ba_24 e = .allowed ↔ established check_e40e3e9871ba_24 e :=
  established_iff check_e40e3e9871ba_24 e
example : tests check_e40e3e9871ba_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十六条（节选）　在大气环境受到严重污染时，可以适时启动政府大气污染防治应急预案，并提前向社会公告。
许可条件与完整事项
-/
def check_cb1297de6897_16 : Rule := ⟨.may, some "在大气环境受到严重污染时", none, .none, "适时启动政府大气污染防治应急预案，并提前向社会公告"⟩
theorem rule_cb1297de6897_16 (e : Evidence) :
    review check_cb1297de6897_16 e = .allowed ↔ established check_cb1297de6897_16 e :=
  established_iff check_cb1297de6897_16 e
example : tests check_cb1297de6897_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十五条（节选）　市、县（区）人民政府文化和旅游主管部门可以会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护目录。
许可条件与完整事项
-/
def check_e5b7f3e671d2_25 : Rule := ⟨.may, none, some "市、县（区）人民政府文化和旅游主管部门", .none, "会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护目录"⟩
theorem rule_e5b7f3e671d2_25 (e : Evidence) :
    review check_e5b7f3e671d2_25 e = .allowed ↔ established check_e5b7f3e671d2_25 e :=
  established_iff check_e5b7f3e671d2_25 e
example : tests check_e5b7f3e671d2_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十六条（节选）　市、县（区）人民政府可以采取政府购买服务等措施，支持公民、法人和其他组织参与提供彰显黄河文化特色、体现黄河文化精神、适宜普及推广的公共文化服务。
许可条件与方式
-/
def check_e5b7f3e671d2_46 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "采取政府购买服务等措施", "支持公民、法人和其他组织参与提供彰显黄河文化特色、体现黄河文化精神、适宜普及推广的公共文化服务"⟩
theorem rule_e5b7f3e671d2_46 (e : Evidence) :
    review check_e5b7f3e671d2_46 e = .allowed ↔ established check_e5b7f3e671d2_46 e :=
  established_iff check_e5b7f3e671d2_46 e
example : tests check_e5b7f3e671d2_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
