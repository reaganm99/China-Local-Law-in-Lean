import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第八条（节选）　立法规划和年度立法计划由主任会议讨论通过。
明示承办与办理环节
-/
def check_d308f6e77b95_8 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "主任会议", .approval, "讨论通过"⟩
theorem rule_d308f6e77b95_8 (e : Evidence) :
    review check_d308f6e77b95_8 e = .matched ↔ confirmed check_d308f6e77b95_8 e :=
  matched_iff check_d308f6e77b95_8 e
example : tests check_d308f6e77b95_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十一条（节选）　立法计划在执行过程中需要调整的，应当开展立法项目评估，由常务委员会法制工作机构提出建议，
明示承办与办理环节
-/
def check_d308f6e77b95_11 : Rule :=
  ⟨"立法计划在执行过程中需要调整的，应当开展立法项目评估，", false, .agency, "常务委员会法制工作机构", .drafting, "提出建议"⟩
theorem rule_d308f6e77b95_11 (e : Evidence) :
    review check_d308f6e77b95_11 e = .matched ↔ confirmed check_d308f6e77b95_11 e :=
  matched_iff check_d308f6e77b95_11 e
example : tests check_d308f6e77b95_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_d308f6e77b95_22 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_d308f6e77b95_22 (e : Evidence) :
    review check_d308f6e77b95_22 e = .matched ↔ confirmed check_d308f6e77b95_22 e :=
  matched_iff check_d308f6e77b95_22 e
example : tests check_d308f6e77b95_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第三十条（节选）　违反本条例第十四条第一款规定,在主要街路两侧建筑物阳台外、平台外、门窗外、外走廊、屋顶吊挂、堆放物品，搭棚设架、晾晒、摆放、安装有碍市容物品的，由城市市容和环境卫生行政主管部门责令改正,处以五十元以上二百元以下罚款。
明示承办与办理环节
-/
def check_aa906319a45d_30 : Rule :=
  ⟨"违反本条例第十四条第一款规定,在主要街路两侧建筑物阳台外、平台外、门窗外、外走廊、屋顶吊挂、堆放物品，搭棚设架、晾晒、摆放、安装有碍市容物品的，", false, .department, "城市市容和环境卫生行政主管部门", .order, "责令改正,处以五十元以上二百元以下罚款"⟩
theorem rule_aa906319a45d_30 (e : Evidence) :
    review check_aa906319a45d_30 e = .matched ↔ confirmed check_aa906319a45d_30 e :=
  matched_iff check_aa906319a45d_30 e
example : tests check_aa906319a45d_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第二十三条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目;已建成的与供水设施和保护饮用水水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
明示承办与办理环节
-/
def check_b01c60b5529a_23 : Rule :=
  ⟨"禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目;已建成的与供水设施和保护饮用水水源无关的建设项目，", false, .government, "县级以上人民政府", .order, "责令拆除或者关闭"⟩
theorem rule_b01c60b5529a_23 (e : Evidence) :
    review check_b01c60b5529a_23 e = .matched ↔ confirmed check_b01c60b5529a_23 e :=
  matched_iff check_b01c60b5529a_23 e
example : tests check_b01c60b5529a_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
