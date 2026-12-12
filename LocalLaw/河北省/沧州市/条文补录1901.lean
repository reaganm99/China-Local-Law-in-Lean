import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第十六条（节选）　鼓励国家机关、事业单位在保证安全的前提下，向社会公众免费开放专用停车场，实行错时共享停车。
政策表述与事项
-/
def check_86ce3c6480e9_16 : Rule := ⟨"", [.encourage], .none, "国家机关、事业单位在保证安全的前提下，向社会公众免费开放专用停车场，实行错时共享停车"⟩
theorem rule_86ce3c6480e9_16 (e : Evidence) (cs : List Claim) :
    review check_86ce3c6480e9_16 e cs = .matchesText ↔ applies check_86ce3c6480e9_16 e cs :=
  matches_iff check_86ce3c6480e9_16 e cs
example : tests check_86ce3c6480e9_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十二条（节选）　鼓励支持科研教学单位、社会组织以及个人，在农业、工业和养殖业等领域开展地下微咸水、咸水开发利用的科学研究和技术推广工作。
政策表述与事项
-/
def check_f5e44d2c5062_12 : Rule := ⟨"", [.encourage, .support], .none, "科研教学单位、社会组织以及个人，在农业、工业和养殖业等领域开展地下微咸水、咸水开发利用的科学研究和技术推广工作"⟩
theorem rule_f5e44d2c5062_12 (e : Evidence) (cs : List Claim) :
    review check_f5e44d2c5062_12 e cs = .matchesText ↔ applies check_f5e44d2c5062_12 e cs :=
  matches_iff check_f5e44d2c5062_12 e cs
example : tests check_f5e44d2c5062_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十七条（节选）　引导重点监控用水单位完善节水管理制度，明确节水目标责任，发挥节水示范带动作用。
政策表述与事项
-/
def check_f5e44d2c5062_17 : Rule := ⟨"", [.guide], .none, "重点监控用水单位完善节水管理制度，明确节水目标责任，发挥节水示范带动作用"⟩
theorem rule_f5e44d2c5062_17 (e : Evidence) (cs : List Claim) :
    review check_f5e44d2c5062_17 e cs = .matchesText ↔ applies check_f5e44d2c5062_17 e cs :=
  matches_iff check_f5e44d2c5062_17 e cs
example : tests check_f5e44d2c5062_17 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第六条（节选）　鼓励使用符合国家标准的节能环保车辆，推进城市公共汽车客运领域节能减排。
政策表述与事项
-/
def check_d18274ccfc10_6 : Rule := ⟨"", [.encourage], .none, "使用符合国家标准的节能环保车辆，推进城市公共汽车客运领域节能减排"⟩
theorem rule_d18274ccfc10_6 (e : Evidence) (cs : List Claim) :
    review check_d18274ccfc10_6 e cs = .matchesText ↔ applies check_d18274ccfc10_6 e cs :=
  matches_iff check_d18274ccfc10_6 e cs
example : tests check_d18274ccfc10_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第十七条（节选）　鼓励新建、改建、扩建的各类工程项目在保证工程质量的前提下，优先使用可现场回收利用的建筑垃圾和其他建筑垃圾综合利用产品。
政策表述与事项
-/
def check_449bf207f876_17 : Rule := ⟨"", [.encourage], .none, "新建、改建、扩建的各类工程项目在保证工程质量的前提下，优先使用可现场回收利用的建筑垃圾和其他建筑垃圾综合利用产品"⟩
theorem rule_449bf207f876_17 (e : Evidence) (cs : List Claim) :
    review check_449bf207f876_17 e cs = .matchesText ↔ applies check_449bf207f876_17 e cs :=
  matches_iff check_449bf207f876_17 e cs
example : tests check_449bf207f876_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第五条（节选）　鼓励通过社会捐赠等方式筹集大运河文化遗产保护资金，专项用于大运河文化遗产保护。
政策表述与事项
-/
def check_123e0dc55969_5 : Rule := ⟨"", [.encourage], .none, "通过社会捐赠等方式筹集大运河文化遗产保护资金，专项用于大运河文化遗产保护"⟩
theorem rule_123e0dc55969_5 (e : Evidence) (cs : List Claim) :
    review check_123e0dc55969_5 e cs = .matchesText ↔ applies check_123e0dc55969_5 e cs :=
  matches_iff check_123e0dc55969_5 e cs
example : tests check_123e0dc55969_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第三十一条（节选）　鼓励公民、法人和其他组织依法成立大运河非物质文化遗产研究机构，设立展示和传承场所，整理和出版有关技艺资料，举办研讨、展演和交流等活动。
政策表述与事项
-/
def check_123e0dc55969_31 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法成立大运河非物质文化遗产研究机构，设立展示和传承场所，整理和出版有关技艺资料，举办研讨、展演和交流等活动"⟩
theorem rule_123e0dc55969_31 (e : Evidence) (cs : List Claim) :
    review check_123e0dc55969_31 e cs = .matchesText ↔ applies check_123e0dc55969_31 e cs :=
  matches_iff check_123e0dc55969_31 e cs
example : tests check_123e0dc55969_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十四条（节选）　鼓励再生水利用，提高水资源利用效率。
政策表述与事项
-/
def check_f9432a4443f3_24 : Rule := ⟨"", [.encourage], .none, "再生水利用，提高水资源利用效率"⟩
theorem rule_f9432a4443f3_24 (e : Evidence) (cs : List Claim) :
    review check_f9432a4443f3_24 e cs = .matchesText ↔ applies check_f9432a4443f3_24 e cs :=
  matches_iff check_f9432a4443f3_24 e cs
example : tests check_f9432a4443f3_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十五条（节选）　支持单位和个人对污泥综合利用及其产生可燃气体的开发利用，推广先进的经济节能的科研成果与技术。
政策表述与事项
-/
def check_f9432a4443f3_25 : Rule := ⟨"", [.support], .none, "单位和个人对污泥综合利用及其产生可燃气体的开发利用，推广先进的经济节能的科研成果与技术"⟩
theorem rule_f9432a4443f3_25 (e : Evidence) (cs : List Claim) :
    review check_f9432a4443f3_25 e cs = .matchesText ↔ applies check_f9432a4443f3_25 e cs :=
  matches_iff check_f9432a4443f3_25 e cs
example : tests check_f9432a4443f3_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十二条（节选）　鼓励和支持单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚和其他崇德向善、服务社会的公益活动，依法保障公益活动当事人的合法权益。
政策表述与事项
-/
def check_70fe7d2fcdf7_12 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚和其他崇德向善、服务社会的公益活动，依法保障公益活动当事人的合法权益"⟩
theorem rule_70fe7d2fcdf7_12 (e : Evidence) (cs : List Claim) :
    review check_70fe7d2fcdf7_12 e cs = .matchesText ↔ applies check_70fe7d2fcdf7_12 e cs :=
  matches_iff check_70fe7d2fcdf7_12 e cs
example : tests check_70fe7d2fcdf7_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第九条（节选）　鼓励和支持社会组织和个人通过投资、捐赠、志愿服务等方式参与爱国卫生工作，开展爱国卫生科学研究，推广先进适用技术。
政策表述与事项
-/
def check_bb1eab8ac1fa_9 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人通过投资、捐赠、志愿服务等方式参与爱国卫生工作，开展爱国卫生科学研究，推广先进适用技术"⟩
theorem rule_bb1eab8ac1fa_9 (e : Evidence) (cs : List Claim) :
    review check_bb1eab8ac1fa_9 e cs = .matchesText ↔ applies check_bb1eab8ac1fa_9 e cs :=
  matches_iff check_bb1eab8ac1fa_9 e cs
example : tests check_bb1eab8ac1fa_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第六条（节选）　鼓励电梯生产、使用、维护保养等单位投保电梯安全责任保险，提高事故赔付能力。
政策表述与事项
-/
def check_729e86370a9c_6 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用、维护保养等单位投保电梯安全责任保险，提高事故赔付能力"⟩
theorem rule_729e86370a9c_6 (e : Evidence) (cs : List Claim) :
    review check_729e86370a9c_6 e cs = .matchesText ↔ applies check_729e86370a9c_6 e cs :=
  matches_iff check_729e86370a9c_6 e cs
example : tests check_729e86370a9c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第二十条（节选）　支持对餐厨垃圾收集、运输、处置的科学研究和技术创新，促进餐厨垃圾的资源化利用和无害化处置。
政策表述与事项
-/
def check_5d81d5b50af1_20 : Rule := ⟨"", [.support], .none, "对餐厨垃圾收集、运输、处置的科学研究和技术创新，促进餐厨垃圾的资源化利用和无害化处置"⟩
theorem rule_5d81d5b50af1_20 (e : Evidence) (cs : List Claim) :
    review check_5d81d5b50af1_20 e cs = .matchesText ↔ applies check_5d81d5b50af1_20 e cs :=
  matches_iff check_5d81d5b50af1_20 e cs
example : tests check_5d81d5b50af1_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
