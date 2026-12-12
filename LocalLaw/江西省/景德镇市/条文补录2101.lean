import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第九条（节选）　人民检察院以及法律规定的其他机关和有关组织可以依法对破坏城市山体生态环境的违法行为提起公益诉讼。
许可条件与完整事项
-/
def check_01a0ac92ed24_9 : Rule := ⟨.may, none, some "人民检察院以及法律规定的其他机关和有关组织", .none, "依法对破坏城市山体生态环境的违法行为提起公益诉讼"⟩
theorem rule_01a0ac92ed24_9 (e : Evidence) :
    review check_01a0ac92ed24_9 e = .allowed ↔ established check_01a0ac92ed24_9 e :=
  established_iff check_01a0ac92ed24_9 e
example : tests check_01a0ac92ed24_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第二十九条（节选）　根据需要，可以要求有关机关、组织的负责人到会说明情况。
许可条件与完整事项
-/
def check_f5c889cb55a4_29 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织的负责人到会说明情况"⟩
theorem rule_f5c889cb55a4_29 (e : Evidence) :
    review check_f5c889cb55a4_29 e = .allowed ↔ established check_f5c889cb55a4_29 e :=
  established_iff check_f5c889cb55a4_29 e
example : tests check_f5c889cb55a4_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四十四条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及县(市、区)人民代表大会常务委员会可以向常务委员会提出法规解释的要求。
许可条件与完整事项
-/
def check_f5c889cb55a4_44 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及县(市、区)人民代表大会常务委员会", .none, "向常务委员会提出法规解释的要求"⟩
theorem rule_f5c889cb55a4_44 (e : Evidence) :
    review check_f5c889cb55a4_44 e = .allowed ↔ established check_f5c889cb55a4_44 e :=
  established_iff check_f5c889cb55a4_44 e
example : tests check_f5c889cb55a4_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十六条（节选）　市、县（市、区）人民政府可以通过财政注资等方式设立陶瓷文化传承创新发展产业基金，发挥财政资金带动社会投资、培育市场需求、促进企业创业成长等作用。
许可条件与完整事项
-/
def check_1b8a3df69929_36 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "通过财政注资等方式设立陶瓷文化传承创新发展产业基金，发挥财政资金带动社会投资、培育市场需求、促进企业创业成长等作用"⟩
theorem rule_1b8a3df69929_36 (e : Evidence) :
    review check_1b8a3df69929_36 e = .allowed ↔ established check_1b8a3df69929_36 e :=
  established_iff check_1b8a3df69929_36 e
example : tests check_1b8a3df69929_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第十四条（节选）　风景名胜区管委会根据森林资源保护、生态恢复和森林防火的需要，可以对风景名胜区采取临时性交通管制、景点封闭和限制游客数量等措施，并予以公告。
许可条件与完整事项
-/
def check_c261f9d6802e_14 : Rule := ⟨.may, some "风景名胜区管委会根据森林资源保护、生态恢复和森林防火的需要", none, .none, "对风景名胜区采取临时性交通管制、景点封闭和限制游客数量等措施，并予以公告"⟩
theorem rule_c261f9d6802e_14 (e : Evidence) :
    review check_c261f9d6802e_14 e = .allowed ↔ established check_c261f9d6802e_14 e :=
  established_iff check_c261f9d6802e_14 e
example : tests check_c261f9d6802e_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
