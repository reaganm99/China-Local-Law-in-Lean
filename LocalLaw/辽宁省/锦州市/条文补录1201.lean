import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第五十七条（节选）　地方性法规经批准后，由常务委员会发布公告予以公布，法规文本应当及时在《锦州日报》刊登，
及时办理
-/
def check_66e50e816a9c_57 : Rule := ⟨.time, "地方性法规经批准后，由常务委员会发布公告予以公布，法规文本", "及时", "在《锦州日报》刊登"⟩
theorem rule_66e50e816a9c_57 (e : Evidence) :
    review check_66e50e816a9c_57 e = .complete ↔ fulfilled check_66e50e816a9c_57 e :=
  complete_iff check_66e50e816a9c_57 e
example : tests check_66e50e816a9c_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第八条（节选）　因文化、公益、商贸会展等活动以及建设需要临时占用城市道路和公园、广场等公共场所，或者搭建临时建筑物、构筑物以及其他设施的，应当按照有关规定办理审批手续，
依指定依据办理
-/
def check_4ca2e7861668_8 : Rule := ⟨.basis, "因文化、公益、商贸会展等活动以及建设需要临时占用城市道路和公园、广场等公共场所，或者搭建临时建筑物、构筑物以及其他设施的，", "按照有关规定", "办理审批手续"⟩
theorem rule_4ca2e7861668_8 (e : Evidence) :
    review check_4ca2e7861668_8 e = .complete ↔ fulfilled check_4ca2e7861668_8 e :=
  complete_iff check_4ca2e7861668_8 e
example : tests check_4ca2e7861668_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十七条（节选）　住宅小区新建、新区开发、旧区改造、道路新建等项目，应当依照国家有关规定设置公共厕所、垃圾中转站、垃圾投放点、垃圾箱（筒）等环境卫生设施，
依指定依据办理
-/
def check_4ca2e7861668_17 : Rule := ⟨.basis, "住宅小区新建、新区开发、旧区改造、道路新建等项目，", "依照国家有关规定", "设置公共厕所、垃圾中转站、垃圾投放点、垃圾箱（筒）等环境卫生设施"⟩
theorem rule_4ca2e7861668_17 (e : Evidence) :
    review check_4ca2e7861668_17 e = .complete ↔ fulfilled check_4ca2e7861668_17 e :=
  complete_iff check_4ca2e7861668_17 e
example : tests check_4ca2e7861668_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十九条（节选）　市、县（市、区）人民政府应当及时组织冬季除雪，
及时办理
-/
def check_4ca2e7861668_19 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "组织冬季除雪"⟩
theorem rule_4ca2e7861668_19 (e : Evidence) :
    review check_4ca2e7861668_19 e = .complete ↔ fulfilled check_4ca2e7861668_19 e :=
  complete_iff check_4ca2e7861668_19 e
example : tests check_4ca2e7861668_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第八条（节选）　畜禽养殖专业户、散养户应当及时对畜禽粪污等废弃物进行收集、贮存、清运，
及时办理
-/
def check_8141e4b42705_8 : Rule := ⟨.time, "畜禽养殖专业户、散养户", "及时", "对畜禽粪污等废弃物进行收集、贮存、清运"⟩
theorem rule_8141e4b42705_8 (e : Evidence) :
    review check_8141e4b42705_8 e = .complete ↔ fulfilled check_8141e4b42705_8 e :=
  complete_iff check_8141e4b42705_8 e
example : tests check_8141e4b42705_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十五条（节选）　畜禽散养密集区所在地县（市、区）及乡镇人民政府应当及时组织对畜禽粪污进行分户收集、集中处理利用。
及时办理
-/
def check_8141e4b42705_15 : Rule := ⟨.time, "畜禽散养密集区所在地县（市、区）及乡镇人民政府", "及时", "组织对畜禽粪污进行分户收集、集中处理利用"⟩
theorem rule_8141e4b42705_15 (e : Evidence) :
    review check_8141e4b42705_15 e = .complete ↔ fulfilled check_8141e4b42705_15 e :=
  complete_iff check_8141e4b42705_15 e
example : tests check_8141e4b42705_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十条（节选）　市、县（市、区）人民政府对存在坍塌、损毁、灭失等重大安全隐患的不可移动红色资源，应当及时开展抢救性保护和修缮、修复。
及时办理
-/
def check_5de7790272c4_20 : Rule := ⟨.time, "市、县（市、区）人民政府对存在坍塌、损毁、灭失等重大安全隐患的不可移动红色资源，", "及时", "开展抢救性保护和修缮、修复"⟩
theorem rule_5de7790272c4_20 (e : Evidence) :
    review check_5de7790272c4_20 e = .complete ↔ fulfilled check_5de7790272c4_20 e :=
  complete_iff check_5de7790272c4_20 e
example : tests check_5de7790272c4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第十三条（节选）　市、县人民政府生态环境主管部门应当定期对水源水质状况进行监测，
周期办理
-/
def check_393c663015b8_13 : Rule := ⟨.period, "市、县人民政府生态环境主管部门", "定期", "对水源水质状况进行监测"⟩
theorem rule_393c663015b8_13 (e : Evidence) :
    review check_393c663015b8_13 e = .complete ↔ fulfilled check_393c663015b8_13 e :=
  complete_iff check_393c663015b8_13 e
example : tests check_393c663015b8_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第十五条（节选）　水源污染事故跨行政区域的,应当及时将有关情况通报可能受污染事故影响地区的人民政府,并报告共同的上一级人民政府。
及时办理
-/
def check_393c663015b8_15 : Rule := ⟨.time, "水源污染事故跨行政区域的,", "及时", "将有关情况通报可能受污染事故影响地区的人民政府,并报告共同的上一级人民政府"⟩
theorem rule_393c663015b8_15 (e : Evidence) :
    review check_393c663015b8_15 e = .complete ↔ fulfilled check_393c663015b8_15 e :=
  complete_iff check_393c663015b8_15 e
example : tests check_393c663015b8_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
