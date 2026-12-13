import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第七十条（节选）　擅自将农牧民集体所有的土地通过出让、转让使用权或者出租等方式用于非农业建设，或者将集体经营性建设用地通过出让、出租等方式交由单位或者个人使用的，由旗县级以上人民政府自然资源主管部门责令限期改正，
责令限期改正事项核对
-/
def check_6e04ed47fe64_70 : Rule :=
  ⟨"擅自将农牧民集体所有的土地通过出让、转让使用权或者出租等方式用于非农业建设，或者将集体经营性建设用地通过出让、出租等方式交由单位或者个人使用的", "旗县级以上人民政府自然资源主管部门", "改正", .deadline⟩
theorem rule_6e04ed47fe64_70 (e : Evidence) :
    review check_6e04ed47fe64_70 e = .matched ↔ confirmed check_6e04ed47fe64_70 e :=
  matched_iff check_6e04ed47fe64_70 e
example : tests check_6e04ed47fe64_70 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第七十一条（节选）　违反本办法规定，拒不履行土地复垦义务的，由旗县级以上人民政府自然资源主管部门责令限期改正；
责令限期改正事项核对
-/
def check_6e04ed47fe64_71 : Rule :=
  ⟨"违反本办法规定，拒不履行土地复垦义务的", "旗县级以上人民政府自然资源主管部门", "改正", .deadline⟩
theorem rule_6e04ed47fe64_71 (e : Evidence) :
    review check_6e04ed47fe64_71 e = .matched ↔ confirmed check_6e04ed47fe64_71 e :=
  matched_iff check_6e04ed47fe64_71 e
example : tests check_6e04ed47fe64_71 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七十四条（节选）　违反本条例规定，学校、幼儿园未履行防欺凌责任的，由教育行政部门责令限期改正，
责令限期改正事项核对
-/
def check_061993441a02_74 : Rule :=
  ⟨"违反本条例规定，学校、幼儿园未履行防欺凌责任的", "教育行政部门", "改正", .deadline⟩
theorem rule_061993441a02_74 (e : Evidence) :
    review check_061993441a02_74 e = .matched ↔ confirmed check_061993441a02_74 e :=
  matched_iff check_061993441a02_74 e
example : tests check_061993441a02_74 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十九条（节选）　特种设备生产单位违反本条例第八条第二款规定，未报送特种设备安全生产情况的，由所在地盟行政公署、设区的市人民政府特种设备安全监督管理部门责令限期报送；
责令限期改正事项核对
-/
def check_9e1afc177b30_49 : Rule :=
  ⟨"特种设备生产单位违反本条例第八条第二款规定，未报送特种设备安全生产情况的", "所在地盟行政公署、设区的市人民政府特种设备安全监督管理部门", "报送", .deadline⟩
theorem rule_9e1afc177b30_49 (e : Evidence) :
    review check_9e1afc177b30_49 e = .matched ↔ confirmed check_9e1afc177b30_49 e :=
  matched_iff check_9e1afc177b30_49 e
example : tests check_9e1afc177b30_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第二十八条（节选）　违反本条例规定，擅自改变使用政府财政投资建设的社会科学普及场所用途的，由有关主管部门责令限期改正；
责令限期改正事项核对
-/
def check_2b2d1807d4ea_28 : Rule :=
  ⟨"违反本条例规定，擅自改变使用政府财政投资建设的社会科学普及场所用途的", "有关主管部门", "改正", .deadline⟩
theorem rule_2b2d1807d4ea_28 (e : Evidence) :
    review check_2b2d1807d4ea_28 e = .matched ↔ confirmed check_2b2d1807d4ea_28 e :=
  matched_iff check_2b2d1807d4ea_28 e
example : tests check_2b2d1807d4ea_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第三十八条（节选）　未经法定程序，擅自改变公共养老服务设施用途的，由主管部门或者所在地人民政府责令改正；
责令改正事项核对
-/
def check_bbafc62abd6b_38 : Rule :=
  ⟨"未经法定程序，擅自改变公共养老服务设施用途的", "主管部门或者所在地人民政府", "改正", .unspecified⟩
theorem rule_bbafc62abd6b_38 (e : Evidence) :
    review check_bbafc62abd6b_38 e = .matched ↔ confirmed check_bbafc62abd6b_38 e :=
  matched_iff check_bbafc62abd6b_38 e
example : tests check_bbafc62abd6b_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第六十条（节选）　违反本条例规定，保护单位无正当理由不履行保护义务的，由旗县级以上人民政府文化主管部门责令限期改正；
责令限期改正事项核对
-/
def check_6aff1fe5dfaf_60 : Rule :=
  ⟨"违反本条例规定，保护单位无正当理由不履行保护义务的", "旗县级以上人民政府文化主管部门", "改正", .deadline⟩
theorem rule_6aff1fe5dfaf_60 (e : Evidence) :
    review check_6aff1fe5dfaf_60 e = .matched ↔ confirmed check_6aff1fe5dfaf_60 e :=
  matched_iff check_6aff1fe5dfaf_60 e
example : tests check_6aff1fe5dfaf_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
