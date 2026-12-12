import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十一条（节选）　有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e4ca6d605263_21 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e4ca6d605263_21 (e : Evidence) :
    review check_e4ca6d605263_21 e = .allowed ↔ established check_e4ca6d605263_21 e :=
  established_iff check_e4ca6d605263_21 e
example : tests check_e4ca6d605263_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十八条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_e4ca6d605263_38 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_e4ca6d605263_38 (e : Evidence) :
    review check_e4ca6d605263_38 e = .allowed ↔ established check_e4ca6d605263_38 e :=
  established_iff check_e4ca6d605263_38 e
example : tests check_e4ca6d605263_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十七条（节选）　市、县（区）人民政府文化和旅游主管部门可以会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护名录。
许可条件与完整事项
-/
def check_4f6fbe856662_27 : Rule := ⟨.may, none, some "市、县（区）人民政府文化和旅游主管部门", .none, "会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护名录"⟩
theorem rule_4f6fbe856662_27 (e : Evidence) :
    review check_4f6fbe856662_27 e = .allowed ↔ established check_4f6fbe856662_27 e :=
  established_iff check_4f6fbe856662_27 e
example : tests check_4f6fbe856662_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十八条（节选）　市、县（区）人民政府可以采取政府购买服务等措施，支持公民、法人和其他组织参与提供彰显黄河文化特色、体现黄河文化精神、适宜普及推广的公共文化服务。
许可条件与方式
-/
def check_4f6fbe856662_48 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "采取政府购买服务等措施", "支持公民、法人和其他组织参与提供彰显黄河文化特色、体现黄河文化精神、适宜普及推广的公共文化服务"⟩
theorem rule_4f6fbe856662_48 (e : Evidence) :
    review check_4f6fbe856662_48 e = .allowed ↔ established check_4f6fbe856662_48 e :=
  established_iff check_4f6fbe856662_48 e
example : tests check_4f6fbe856662_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
