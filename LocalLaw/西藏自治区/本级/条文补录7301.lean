import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三条（节选）　本条例所称人民调解，是指人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷的活动。
定义的属类与限定语核对
-/
def check_396b79cd5006_3 : Rule :=
  ⟨"人民调解", "人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷", "活动", []⟩
theorem rule_396b79cd5006_3 (e : Evidence) :
    review check_396b79cd5006_3 e = .matched ↔ fits check_396b79cd5006_3 e :=
  matched_iff check_396b79cd5006_3 e
example : tests check_396b79cd5006_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第七十七条（节选）　本办法所称公共就业服务机构，是指由政府设立的，向用人单位和劳动者提供免费就业服务的公益性机构。
定义的属类与限定语核对
-/
def check_c2c340bb3ca0_77 : Rule :=
  ⟨"公共就业服务机构", "由政府设立的，向用人单位和劳动者提供免费就业服务", "公益性机构", []⟩
theorem rule_c2c340bb3ca0_77 (e : Evidence) :
    review check_c2c340bb3ca0_77 e = .matched ↔ fits check_c2c340bb3ca0_77 e :=
  matched_iff check_c2c340bb3ca0_77 e
example : tests check_c2c340bb3ca0_77 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二条（节选）　本办法所称老年人，是指60周岁以上的公民。
定义的属类与限定语核对
-/
def check_d526e8aaf9ea_2 : Rule :=
  ⟨"老年人", "60周岁以上", "公民", []⟩
theorem rule_d526e8aaf9ea_2 (e : Evidence) :
    review check_d526e8aaf9ea_2 e = .matched ↔ fits check_d526e8aaf9ea_2 e :=
  matched_iff check_d526e8aaf9ea_2 e
example : tests check_d526e8aaf9ea_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三条（节选）　本条例所称志愿服务，是指不以获得报酬为目的，自愿以知识、技能、体能和时间等，服务社会和帮助他人的公益性活动。
定义的属类与限定语核对
-/
def check_4981980315b6_3 : Rule :=
  ⟨"志愿服务", "不以获得报酬为目的，自愿以知识、技能、体能和时间等，服务社会和帮助他人", "公益性活动", []⟩
theorem rule_4981980315b6_3 (e : Evidence) :
    review check_4981980315b6_3 e = .matched ↔ fits check_4981980315b6_3 e :=
  matched_iff check_4981980315b6_3 e
example : tests check_4981980315b6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四条（节选）　本条例所称县级以上人民政府文化市场行政主管部门是指文化行政主管部门、广播电影电视行政主管部门、新闻出版行政主管部门等对文化市场具有行政执法权的单位。
定义的属类与限定语核对
-/
def check_b62d991f8e76_4 : Rule :=
  ⟨"县级以上人民政府文化市场行政主管部门", "文化行政主管部门、广播电影电视行政主管部门、新闻出版行政主管部门等对文化市场具有行政执法权", "单位", []⟩
theorem rule_b62d991f8e76_4 (e : Evidence) :
    review check_b62d991f8e76_4 e = .matched ↔ fits check_b62d991f8e76_4 e :=
  matched_iff check_b62d991f8e76_4 e
example : tests check_b62d991f8e76_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二十五条（节选）　本条例所称民用机场规划用地保护区域，是指根据民用机场总体规划，为保障机场远期发展和民用航空安全需要划定的建设控制区域。
定义的属类与限定语核对
-/
def check_655d09f74285_25 : Rule :=
  ⟨"民用机场规划用地保护区域", "根据民用机场总体规划，为保障机场远期发展和民用航空安全需要划定", "建设控制区域", []⟩
theorem rule_655d09f74285_25 (e : Evidence) :
    review check_655d09f74285_25 e = .matched ↔ fits check_655d09f74285_25 e :=
  matched_iff check_655d09f74285_25 e
example : tests check_655d09f74285_25 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第四十二条（节选）　本条例所称民办非企业单位是指企事业单位、社会团体和其他社会力量以及公民个人，利用非国有资产举办的从事非营利性社会服务活动的社会组织。
定义的属类与限定语核对
-/
def check_573444d651a1_42 : Rule :=
  ⟨"民办非企业单位", "企事业单位、社会团体和其他社会力量以及公民个人，利用非国有资产举办的从事非营利性社会服务活动", "社会组织", []⟩
theorem rule_573444d651a1_42 (e : Evidence) :
    review check_573444d651a1_42 e = .matched ↔ fits check_573444d651a1_42 e :=
  matched_iff check_573444d651a1_42 e
example : tests check_573444d651a1_42 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
