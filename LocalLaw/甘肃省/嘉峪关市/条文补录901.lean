import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第八条（节选）　任何单位和个人有权劝阻和举报破坏市容和环境卫生的行为。
主体权利行使
-/
def check_67478a49b90c_8 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻和举报破坏市容和环境卫生的行为"⟩
theorem rule_67478a49b90c_8 (x : Request) :
    basis check_67478a49b90c_8 x = .entitled ↔ established check_67478a49b90c_8 x :=
  basis_iff check_67478a49b90c_8 x
example : tests check_67478a49b90c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第二十条（节选）　业主可以设立业主大会。
主体许可行为
-/
def check_7aabbf2f887c_20 : Rule := ⟨.may, none, some "业主", "设立业主大会"⟩
theorem rule_7aabbf2f887c_20 (x : Request) :
    basis check_7aabbf2f887c_20 x = .allowed ↔ established check_7aabbf2f887c_20 x :=
  basis_iff check_7aabbf2f887c_20 x
example : tests check_7aabbf2f887c_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第二十四条（节选）　业主委员会未按照规定召集业主大会会议的，业主可以请求物业所在地的街道办事处、镇人民政府责令限期召集；
条件许可行为
-/
def check_7aabbf2f887c_24 : Rule := ⟨.may, some "业主委员会未按照规定召集业主大会会议的", some "业主", "请求物业所在地的街道办事处、镇人民政府责令限期召集"⟩
theorem rule_7aabbf2f887c_24 (x : Request) :
    basis check_7aabbf2f887c_24 x = .allowed ↔ established check_7aabbf2f887c_24 x :=
  basis_iff check_7aabbf2f887c_24 x
example : tests check_7aabbf2f887c_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第十一条（节选）　专门委员会、常务委员会工作机构可以参加由市人民政府及其部门或者社会团体组织起草地方性法规草案的有关调研论证活动。
主体许可行为
-/
def check_212ad163d4c3_11 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "参加由市人民政府及其部门或者社会团体组织起草地方性法规草案的有关调研论证活动"⟩
theorem rule_212ad163d4c3_11 (x : Request) :
    basis check_212ad163d4c3_11 x = .allowed ↔ established check_212ad163d4c3_11 x :=
  basis_iff check_212ad163d4c3_11 x
example : tests check_212ad163d4c3_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十四条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_212ad163d4c3_24 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_212ad163d4c3_24 (x : Request) :
    basis check_212ad163d4c3_24 x = .allowed ↔ established check_212ad163d4c3_24 x :=
  basis_iff check_212ad163d4c3_24 x
example : tests check_212ad163d4c3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第三十五条（节选）　常务委员会地方性法规案审议期间，常务委员会组成人员可以要求组织视察、座谈或者听证。
条件许可行为
-/
def check_212ad163d4c3_35 : Rule := ⟨.may, some "常务委员会地方性法规案审议期间", some "常务委员会组成人员", "要求组织视察、座谈或者听证"⟩
theorem rule_212ad163d4c3_35 (x : Request) :
    basis check_212ad163d4c3_35 x = .allowed ↔ established check_212ad163d4c3_35 x :=
  basis_iff check_212ad163d4c3_35 x
example : tests check_212ad163d4c3_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十一条（节选）　制定或者修改的地方性法规实施满两年的，有关专门委员会、常务委员会有关工作机构可以向主任会议提出进行立法后评估的建议意见。
条件许可行为
-/
def check_212ad163d4c3_41 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "有关专门委员会、常务委员会有关工作机构", "向主任会议提出进行立法后评估的建议意见"⟩
theorem rule_212ad163d4c3_41 (x : Request) :
    basis check_212ad163d4c3_41 x = .allowed ↔ established check_212ad163d4c3_41 x :=
  basis_iff check_212ad163d4c3_41 x
example : tests check_212ad163d4c3_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和各专门委员会可以向常务委员会提出地方性法规解释要求。
主体许可行为
-/
def check_212ad163d4c3_46 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和各专门委员会", "向常务委员会提出地方性法规解释要求"⟩
theorem rule_212ad163d4c3_46 (x : Request) :
    basis check_212ad163d4c3_46 x = .allowed ↔ established check_212ad163d4c3_46 x :=
  basis_iff check_212ad163d4c3_46 x
example : tests check_212ad163d4c3_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第五条（节选）　绿化委员会可以对权属明确、交通方便、符合国土空间规划、适宜种植条件的区域规划义务植树示范基地。
主体许可行为
-/
def check_8abb29f24d27_5 : Rule := ⟨.may, none, some "绿化委员会", "对权属明确、交通方便、符合国土空间规划、适宜种植条件的区域规划义务植树示范基地"⟩
theorem rule_8abb29f24d27_5 (x : Request) :
    basis check_8abb29f24d27_5 x = .allowed ↔ established check_8abb29f24d27_5 x :=
  basis_iff check_8abb29f24d27_5 x
example : tests check_8abb29f24d27_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
