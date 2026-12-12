import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第四条（节选）　传统村落保护应当遵循科学规划、统筹指导，
同一记录办理事项核对
-/
def check_26db3c0682d0_4 : Rule :=
  ⟨"传统村落保护应当", false, .actFollow, "科学规划、统筹指导"⟩
theorem rule_26db3c0682d0_4 (e : Evidence) :
    review check_26db3c0682d0_4 e = .matched ↔ backed check_26db3c0682d0_4 e :=
  matched_iff check_26db3c0682d0_4 e
example : tests check_26db3c0682d0_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十一条（节选）　重点保护传统建筑的修缮应当遵循修旧如旧的原则，
同一记录办理事项核对
-/
def check_26db3c0682d0_31 : Rule :=
  ⟨"重点保护传统建筑的修缮应当", false, .actFollow, "修旧如旧的原则"⟩
theorem rule_26db3c0682d0_31 (e : Evidence) :
    review check_26db3c0682d0_31 e = .matched ↔ backed check_26db3c0682d0_31 e :=
  matched_iff check_26db3c0682d0_31 e
example : tests check_26db3c0682d0_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十一条（节选）　公园广场内的经营者应当遵守公园广场管理制度，
同一记录办理事项核对
-/
def check_fdcc39418e9d_21 : Rule :=
  ⟨"公园广场内的经营者应当", false, .actObserve, "公园广场管理制度"⟩
theorem rule_fdcc39418e9d_21 (e : Evidence) :
    review check_fdcc39418e9d_21 e = .matched ↔ backed check_fdcc39418e9d_21 e :=
  matched_iff check_fdcc39418e9d_21 e
example : tests check_fdcc39418e9d_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十二条（节选）　物业服务人应当配合充电基础设施建设安装工作，
同一记录办理事项核对
-/
def check_3d6189a46710_22 : Rule :=
  ⟨"物业服务人应当", false, .actAssist, "充电基础设施建设安装工作"⟩
theorem rule_3d6189a46710_22 (e : Evidence) :
    review check_3d6189a46710_22 e = .matched ↔ backed check_3d6189a46710_22 e :=
  matched_iff check_3d6189a46710_22 e
example : tests check_3d6189a46710_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第十七条（节选）　村寨所在地的乡镇人民政府应当组织村民委员会按照相邻联系原则划分消防联防协作区，
同一记录办理事项核对
-/
def check_adef084d0f67_17 : Rule :=
  ⟨"村寨所在地的乡镇人民政府应当", false, .actOrganize, "村民委员会按照相邻联系原则划分消防联防协作区"⟩
theorem rule_adef084d0f67_17 (e : Evidence) :
    review check_adef084d0f67_17 e = .matched ↔ backed check_adef084d0f67_17 e :=
  matched_iff check_adef084d0f67_17 e
example : tests check_adef084d0f67_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二十七条（节选）　无障碍停车位应当设置免费停放标志。
同一记录办理事项核对
-/
def check_892e1d1ea7c3_27 : Rule :=
  ⟨"无障碍停车位应当", false, .actSetUp, "免费停放标志"⟩
theorem rule_892e1d1ea7c3_27 (e : Evidence) :
    review check_892e1d1ea7c3_27 e = .matched ↔ backed check_892e1d1ea7c3_27 e :=
  matched_iff check_892e1d1ea7c3_27 e
example : tests check_892e1d1ea7c3_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第九条（节选）　编制立法规划和立法计划，应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_625dff11d637_9 : Rule :=
  ⟨"编制立法规划和立法计划，应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_625dff11d637_9 (e : Evidence) :
    review check_625dff11d637_9 e = .matched ↔ backed check_625dff11d637_9 e :=
  matched_iff check_625dff11d637_9 e
example : tests check_625dff11d637_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第八条（节选）　新闻媒体应当开展反食品浪费法律、法规以及相关标准和知识的公益宣传，
同一记录办理事项核对
-/
def check_fc52fb5af7e9_8 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "反食品浪费法律、法规以及相关标准和知识的公益宣传"⟩
theorem rule_fc52fb5af7e9_8 (e : Evidence) :
    review check_fc52fb5af7e9_8 e = .matched ↔ backed check_fc52fb5af7e9_8 e :=
  matched_iff check_fc52fb5af7e9_8 e
example : tests check_fc52fb5af7e9_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
