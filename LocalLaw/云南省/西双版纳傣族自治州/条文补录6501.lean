import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第二十四条（节选）　本条例经自治州人民代表大会审议通过，报云南省人民代表大会常务委员会批准，由自治州人民代表大会常务委员会公布施行。
明示承办与办理环节
-/
def check_345e838f8ecd_24 : Rule :=
  ⟨"本条例经自治州人民代表大会审议通过，报云南省人民代表大会常务委员会批准，", false, .standing, "自治州人民代表大会常务委员会", .publication, "公布施行"⟩
theorem rule_345e838f8ecd_24 (e : Evidence) :
    review check_345e838f8ecd_24 e = .matched ↔ confirmed check_345e838f8ecd_24 e :=
  matched_iff check_345e838f8ecd_24 e
example : tests check_345e838f8ecd_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文节选
第三十三条（节选）　地方性法规案审议中提出的重大意见一时难以协调解决的，或者有关方面对地方性法规草案中的重要问题意见不一致的，有关委员会应当与法制委员会、法制工作委员会和提案人协商，并将协商意见向主任会议报告，由主任会议决定该法规草案继续审议、暂缓审议或者搁置审议。
明示承办与办理环节
-/
def check_652c6102c8f6_33 : Rule :=
  ⟨"地方性法规案审议中提出的重大意见一时难以协调解决的，或者有关方面对地方性法规草案中的重要问题意见不一致的，有关委员会应当与法制委员会、法制工作委员会和提案人协商，并将协商意见向主任会议报告，", false, .meeting, "主任会议", .decision, "决定该法规草案继续审议、暂缓审议或者搁置审议"⟩
theorem rule_652c6102c8f6_33 (e : Evidence) :
    review check_652c6102c8f6_33 e = .matched ↔ confirmed check_652c6102c8f6_33 e :=
  matched_iff check_652c6102c8f6_33 e
example : tests check_652c6102c8f6_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
