import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十六条（节选）　山体修复治理责任主体应当制定山体修复治理方案，
同一记录办理事项核对
-/
def check_3672ba66ac04_16 : Rule :=
  ⟨"山体修复治理责任主体应当", false, .actMake, "山体修复治理方案"⟩
theorem rule_3672ba66ac04_16 (e : Evidence) :
    review check_3672ba66ac04_16 e = .matched ↔ backed check_3672ba66ac04_16 e :=
  matched_iff check_3672ba66ac04_16 e
example : tests check_3672ba66ac04_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三条（节选）　制定地方性法规应当遵循宪法和法律的基本原则，
同一记录办理事项核对
-/
def check_d80fd827f5dc_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "宪法和法律的基本原则"⟩
theorem rule_d80fd827f5dc_3 (e : Evidence) :
    review check_d80fd827f5dc_3 e = .matched ↔ backed check_d80fd827f5dc_3 e :=
  matched_iff check_d80fd827f5dc_3 e
example : tests check_d80fd827f5dc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第二十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_d80fd827f5dc_24 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_d80fd827f5dc_24 (e : Evidence) :
    review check_d80fd827f5dc_24 e = .matched ↔ backed check_d80fd827f5dc_24 e :=
  matched_iff check_d80fd827f5dc_24 e
example : tests check_d80fd827f5dc_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十八条（节选）　公共交通专用车道沿线信号灯路口应当设置优先信号灯控制，
同一记录办理事项核对
-/
def check_85417078c8b3_18 : Rule :=
  ⟨"公共交通专用车道沿线信号灯路口应当", false, .actSetUp, "优先信号灯控制"⟩
theorem rule_85417078c8b3_18 (e : Evidence) :
    review check_85417078c8b3_18 e = .matched ↔ backed check_85417078c8b3_18 e :=
  matched_iff check_85417078c8b3_18 e
example : tests check_85417078c8b3_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第二十八条（节选）　从事环境卫生作业服务的企（事）业单位，应当遵循市容和环境卫生作业服务规范，
同一记录办理事项核对
-/
def check_706c2240a204_28 : Rule :=
  ⟨"从事环境卫生作业服务的企（事）业单位，应当", false, .actFollow, "市容和环境卫生作业服务规范"⟩
theorem rule_706c2240a204_28 (e : Evidence) :
    review check_706c2240a204_28 e = .matched ↔ backed check_706c2240a204_28 e :=
  matched_iff check_706c2240a204_28 e
example : tests check_706c2240a204_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十三条（节选）　车站、商场、集贸市场、旅游景点、文化体育场所及其他人流集聚场所，应当设置垃圾收集容器、公共厕所及其他环境卫生设施。
同一记录办理事项核对
-/
def check_706c2240a204_33 : Rule :=
  ⟨"车站、商场、集贸市场、旅游景点、文化体育场所及其他人流集聚场所，应当", false, .actSetUp, "垃圾收集容器、公共厕所及其他环境卫生设施"⟩
theorem rule_706c2240a204_33 (e : Evidence) :
    review check_706c2240a204_33 e = .matched ↔ backed check_706c2240a204_33 e :=
  matched_iff check_706c2240a204_33 e
example : tests check_706c2240a204_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第三十一条（节选）　气象灾害应急预案启动后，县级以上气象主管机构应当组织所属的气象台站对灾害性天气进行跟踪监测，
同一记录办理事项核对
-/
def check_85c3ef75d930_31 : Rule :=
  ⟨"气象灾害应急预案启动后，县级以上气象主管机构应当", false, .actOrganize, "所属的气象台站对灾害性天气进行跟踪监测"⟩
theorem rule_85c3ef75d930_31 (e : Evidence) :
    review check_85c3ef75d930_31 e = .matched ↔ backed check_85c3ef75d930_31 e :=
  matched_iff check_85c3ef75d930_31 e
example : tests check_85c3ef75d930_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十九条（节选）　科学技术工作者应当遵守职业道德及学术规范，
同一记录办理事项核对
-/
def check_01507dc4aa16_39 : Rule :=
  ⟨"科学技术工作者应当", false, .actObserve, "职业道德及学术规范"⟩
theorem rule_01507dc4aa16_39 (e : Evidence) :
    review check_01507dc4aa16_39 e = .matched ↔ backed check_01507dc4aa16_39 e :=
  matched_iff check_01507dc4aa16_39 e
example : tests check_01507dc4aa16_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十三条（节选）　普查结果应当告知所有权人、使用人，
同一记录办理事项核对
-/
def check_316188302870_13 : Rule :=
  ⟨"普查结果应当", false, .actInform, "所有权人、使用人"⟩
theorem rule_316188302870_13 (e : Evidence) :
    review check_316188302870_13 e = .matched ↔ backed check_316188302870_13 e :=
  matched_iff check_316188302870_13 e
example : tests check_316188302870_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十七条（节选）　本溪湖工业遗产群的旅游开发或者其他经营活动，应当遵守本溪湖工业遗产群的文物保护管理规定，
同一记录办理事项核对
-/
def check_316188302870_27 : Rule :=
  ⟨"本溪湖工业遗产群的旅游开发或者其他经营活动，应当", false, .actObserve, "本溪湖工业遗产群的文物保护管理规定"⟩
theorem rule_316188302870_27 (e : Evidence) :
    review check_316188302870_27 e = .matched ↔ backed check_316188302870_27 e :=
  matched_iff check_316188302870_27 e
example : tests check_316188302870_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十三条（节选）　环城森林公园的义务植树责任单位，应当履行植树义务。
同一记录办理事项核对
-/
def check_98ce71ba8d75_13 : Rule :=
  ⟨"环城森林公园的义务植树责任单位，应当", false, .actFulfill, "植树义务"⟩
theorem rule_98ce71ba8d75_13 (e : Evidence) :
    review check_98ce71ba8d75_13 e = .matched ↔ backed check_98ce71ba8d75_13 e :=
  matched_iff check_98ce71ba8d75_13 e
example : tests check_98ce71ba8d75_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
