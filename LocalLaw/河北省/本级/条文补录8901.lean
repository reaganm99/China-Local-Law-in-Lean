import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第四十一条（节选）　违反本条例规定，在耕地、林地和乡村公益性墓地以外的其他地方建造坟墓的，由县级以上人民政府民政部门或者有关部门责令限期改正。
责令限期改正事项核对
-/
def check_7b6cd4d00a7e_41 : Rule :=
  ⟨"违反本条例规定，在耕地、林地和乡村公益性墓地以外的其他地方建造坟墓的", "县级以上人民政府民政部门或者有关部门", "改正", .deadline⟩
theorem rule_7b6cd4d00a7e_41 (e : Evidence) :
    review check_7b6cd4d00a7e_41 e = .matched ↔ confirmed check_7b6cd4d00a7e_41 e :=
  matched_iff check_7b6cd4d00a7e_41 e
example : tests check_7b6cd4d00a7e_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四十六条（节选）　政府有关部门工作人员在集体协商工作中不履行职责，或者玩忽职守、滥用职权、徇私舞弊的，由有关主管部门责令改正；
责令改正事项核对
-/
def check_2e375e61cdda_46 : Rule :=
  ⟨"政府有关部门工作人员在集体协商工作中不履行职责，或者玩忽职守、滥用职权、徇私舞弊的", "有关主管部门", "改正", .unspecified⟩
theorem rule_2e375e61cdda_46 (e : Evidence) :
    review check_2e375e61cdda_46 e = .matched ↔ confirmed check_2e375e61cdda_46 e :=
  matched_iff check_2e375e61cdda_46 e
example : tests check_2e375e61cdda_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十三条（节选）　违反本条例第二十二条第一款规定的，由乡（镇）人民政府或者县级以上人民政府农业行政主管部门责令改正；
责令改正事项核对
-/
def check_42084d06dd79_33 : Rule :=
  ⟨"违反本条例第二十二条第一款规定的", "乡（镇）人民政府或者县级以上人民政府农业行政主管部门", "改正", .unspecified⟩
theorem rule_42084d06dd79_33 (e : Evidence) :
    review check_42084d06dd79_33 e = .matched ↔ confirmed check_42084d06dd79_33 e :=
  matched_iff check_42084d06dd79_33 e
example : tests check_42084d06dd79_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第六十三条（节选）　违反本条例规定，拒不招收农民工子女入学的，由县级以上人民政府教育行政部门责令限期改正；
责令限期改正事项核对
-/
def check_452f45bcf5e9_63 : Rule :=
  ⟨"违反本条例规定，拒不招收农民工子女入学的", "县级以上人民政府教育行政部门", "改正", .deadline⟩
theorem rule_452f45bcf5e9_63 (e : Evidence) :
    review check_452f45bcf5e9_63 e = .matched ↔ confirmed check_452f45bcf5e9_63 e :=
  matched_iff check_452f45bcf5e9_63 e
example : tests check_452f45bcf5e9_63 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第七十一条（节选）　擅自将农民集体所有的土地通过出让、转让使用权或者出租等方式用于非农业建设，或者违反本条例规定，将集体经营性建设用地通过出让、出租等方式交由单位或者个人使用的，由县级以上人民政府自然资源主管部门责令限期改正，
责令限期改正事项核对
-/
def check_ee9f3207d4c1_71 : Rule :=
  ⟨"擅自将农民集体所有的土地通过出让、转让使用权或者出租等方式用于非农业建设，或者违反本条例规定，将集体经营性建设用地通过出让、出租等方式交由单位或者个人使用的", "县级以上人民政府自然资源主管部门", "改正", .deadline⟩
theorem rule_ee9f3207d4c1_71 (e : Evidence) :
    review check_ee9f3207d4c1_71 e = .matched ↔ confirmed check_ee9f3207d4c1_71 e :=
  matched_iff check_ee9f3207d4c1_71 e
example : tests check_ee9f3207d4c1_71 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
