import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十四条（节选）　在遗址建设控制地带内进行工程建设，应当符合其保护规划要求，
正向行为及其限定核对
-/
def check_025ef944d995_14 : Rule :=
  ⟨"在遗址建设控制地带内进行工程建设，", .duty, none, "符合", "其保护规划要求"⟩
theorem rule_025ef944d995_14 (e : Evidence) :
    review check_025ef944d995_14 e = .fulfilled ∨ review check_025ef944d995_14 e = .exercised ∨
      review check_025ef944d995_14 e = .prohibited ↔ occurred check_025ef944d995_14 e :=
  event_iff check_025ef944d995_14 e
example : tests check_025ef944d995_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第三十四条（节选）　伊洛河流域在建、已建露天矿山企业应当承担露天矿山生态修复责任。
正向行为及其限定核对
-/
def check_935c4c01bb83_34 : Rule :=
  ⟨"伊洛河流域在建、已建露天矿山企业", .duty, none, "承担", "露天矿山生态修复责任"⟩
theorem rule_935c4c01bb83_34 (e : Evidence) :
    review check_935c4c01bb83_34 e = .fulfilled ∨ review check_935c4c01bb83_34 e = .exercised ∨
      review check_935c4c01bb83_34 e = .prohibited ↔ occurred check_935c4c01bb83_34 e :=
  event_iff check_935c4c01bb83_34 e
example : tests check_935c4c01bb83_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第十三条（节选）　业主大会会议可以采用现场或者互联网等方式召开；
可选行为及其限定核对
-/
def check_f5f9713e0230_13 : Rule :=
  ⟨"业主大会会议", .option, none, "采用", "现场或者互联网等方式召开"⟩
theorem rule_f5f9713e0230_13 (e : Evidence) :
    review check_f5f9713e0230_13 e = .fulfilled ∨ review check_f5f9713e0230_13 e = .exercised ∨
      review check_f5f9713e0230_13 e = .prohibited ↔ occurred check_f5f9713e0230_13 e :=
  event_iff check_f5f9713e0230_13 e
example : tests check_f5f9713e0230_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第三十一条（节选）　公园和广场主管部门可以依法委托公园和广场管理机构，
可选行为及其限定核对
-/
def check_9884e0b93c7b_31 : Rule :=
  ⟨"公园和广场主管部门", .option, (some "依法"), "委托", "公园和广场管理机构"⟩
theorem rule_9884e0b93c7b_31 (e : Evidence) :
    review check_9884e0b93c7b_31 e = .fulfilled ∨ review check_9884e0b93c7b_31 e = .exercised ∨
      review check_9884e0b93c7b_31 e = .prohibited ↔ occurred check_9884e0b93c7b_31 e :=
  event_iff check_9884e0b93c7b_31 e
example : tests check_9884e0b93c7b_31 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十二条（节选）　在历史文化名城保护范围内从事建设活动，不得影响历史城区，
禁止行为与对象同案核对
-/
def check_1729a8f7a203_22 : Rule :=
  ⟨"在历史文化名城保护范围内从事建设活动，", .ban, none, "影响", "历史城区"⟩
theorem rule_1729a8f7a203_22 (e : Evidence) :
    review check_1729a8f7a203_22 e = .fulfilled ∨ review check_1729a8f7a203_22 e = .exercised ∨
      review check_1729a8f7a203_22 e = .prohibited ↔ occurred check_1729a8f7a203_22 e :=
  event_iff check_1729a8f7a203_22 e
example : tests check_1729a8f7a203_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十五条（节选）　在文物保护单位保护范围内，不得新建建筑物、构筑物，
禁止行为与对象同案核对
-/
def check_a3a759068a4b_35 : Rule :=
  ⟨"在文物保护单位保护范围内，", .ban, none, "新建", "建筑物、构筑物"⟩
theorem rule_a3a759068a4b_35 (e : Evidence) :
    review check_a3a759068a4b_35 e = .fulfilled ∨ review check_a3a759068a4b_35 e = .exercised ∨
      review check_a3a759068a4b_35 e = .prohibited ↔ occurred check_a3a759068a4b_35 e :=
  event_iff check_a3a759068a4b_35 e
example : tests check_a3a759068a4b_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第七条（节选）　市、县、区市容环境卫生行政主管部门和文化广电和旅游、教育、卫生健康等行政管理部门，以及机场、车站、码头、旅游景点等公共场所的经营或者管理单位，应当加强市容环境卫生的宣传教育，
正向行为及其限定核对
-/
def check_093afb1bf54f_7 : Rule :=
  ⟨"市、县、区市容环境卫生行政主管部门和文化广电和旅游、教育、卫生健康等行政管理部门，以及机场、车站、码头、旅游景点等公共场所的经营或者管理单位，", .duty, none, "加强", "市容环境卫生的宣传教育"⟩
theorem rule_093afb1bf54f_7 (e : Evidence) :
    review check_093afb1bf54f_7 e = .fulfilled ∨ review check_093afb1bf54f_7 e = .exercised ∨
      review check_093afb1bf54f_7 e = .prohibited ↔ occurred check_093afb1bf54f_7 e :=
  event_iff check_093afb1bf54f_7 e
example : tests check_093afb1bf54f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第八条（节选）　在市容和环境卫生工作中成绩显著的单位和个人，各级人民政府应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_093afb1bf54f_8 : Rule :=
  ⟨"在市容和环境卫生工作中成绩显著的单位和个人，各级人民政府", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_093afb1bf54f_8 (e : Evidence) :
    review check_093afb1bf54f_8 e = .fulfilled ∨ review check_093afb1bf54f_8 e = .exercised ∨
      review check_093afb1bf54f_8 e = .prohibited ↔ occurred check_093afb1bf54f_8 e :=
  event_iff check_093afb1bf54f_8 e
example : tests check_093afb1bf54f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十五条（节选）　沿街商户应当保持店面容貌整洁，
正向行为及其限定核对
-/
def check_093afb1bf54f_15 : Rule :=
  ⟨"沿街商户", .duty, none, "保持", "店面容貌整洁"⟩
theorem rule_093afb1bf54f_15 (e : Evidence) :
    review check_093afb1bf54f_15 e = .fulfilled ∨ review check_093afb1bf54f_15 e = .exercised ∨
      review check_093afb1bf54f_15 e = .prohibited ↔ occurred check_093afb1bf54f_15 e :=
  event_iff check_093afb1bf54f_15 e
example : tests check_093afb1bf54f_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十四条（节选）　在市区运行的机动车辆，应当保持外形完好、整洁。
正向行为及其限定核对
-/
def check_093afb1bf54f_24 : Rule :=
  ⟨"在市区运行的机动车辆，", .duty, none, "保持", "外形完好、整洁"⟩
theorem rule_093afb1bf54f_24 (e : Evidence) :
    review check_093afb1bf54f_24 e = .fulfilled ∨ review check_093afb1bf54f_24 e = .exercised ∨
      review check_093afb1bf54f_24 e = .prohibited ↔ occurred check_093afb1bf54f_24 e :=
  event_iff check_093afb1bf54f_24 e
example : tests check_093afb1bf54f_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十八条（节选）　公共厕所应当设置明显标志，
正向行为及其限定核对
-/
def check_093afb1bf54f_28 : Rule :=
  ⟨"公共厕所", .duty, none, "设置", "明显标志"⟩
theorem rule_093afb1bf54f_28 (e : Evidence) :
    review check_093afb1bf54f_28 e = .fulfilled ∨ review check_093afb1bf54f_28 e = .exercised ∨
      review check_093afb1bf54f_28 e = .prohibited ↔ occurred check_093afb1bf54f_28 e :=
  event_iff check_093afb1bf54f_28 e
example : tests check_093afb1bf54f_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第七条（节选）　供电、供水、供热、供气、通信、排水等相关单位，应当保障城市轨道交通的正常建设和运营需要。
正向行为及其限定核对
-/
def check_cbeff2c52096_7 : Rule :=
  ⟨"供电、供水、供热、供气、通信、排水等相关单位，", .duty, none, "保障", "城市轨道交通的正常建设和运营需要"⟩
theorem rule_cbeff2c52096_7 (e : Evidence) :
    review check_cbeff2c52096_7 e = .fulfilled ∨ review check_cbeff2c52096_7 e = .exercised ∨
      review check_cbeff2c52096_7 e = .prohibited ↔ occurred check_cbeff2c52096_7 e :=
  event_iff check_cbeff2c52096_7 e
example : tests check_cbeff2c52096_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十四条（节选）　经市人民政府批准，城市轨道交通经营单位对城市轨道交通用地范围和相关联的地下、地上空间区域、邻近区域，与城市轨道交通设施结构上不可分割、工程上应当统一规划设计和实施的开发项目，
正向行为及其限定核对
-/
def check_cbeff2c52096_14 : Rule :=
  ⟨"经市人民政府批准，城市轨道交通经营单位对城市轨道交通用地范围和相关联的地下、地上空间区域、邻近区域，与城市轨道交通设施结构上不可分割、工程上", .duty, (some "统一"), "规划", "设计和实施的开发项目"⟩
theorem rule_cbeff2c52096_14 (e : Evidence) :
    review check_cbeff2c52096_14 e = .fulfilled ∨ review check_cbeff2c52096_14 e = .exercised ∨
      review check_cbeff2c52096_14 e = .prohibited ↔ occurred check_cbeff2c52096_14 e :=
  event_iff check_cbeff2c52096_14 e
example : tests check_cbeff2c52096_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第十九条（节选）　集中供热区域内的单位和个人应当使用集中供应的热源，
正向行为及其限定核对
-/
def check_93b9ec6be6c3_19 : Rule :=
  ⟨"集中供热区域内的单位和个人", .duty, none, "使用", "集中供应的热源"⟩
theorem rule_93b9ec6be6c3_19 (e : Evidence) :
    review check_93b9ec6be6c3_19 e = .fulfilled ∨ review check_93b9ec6be6c3_19 e = .exercised ∨
      review check_93b9ec6be6c3_19 e = .prohibited ↔ occurred check_93b9ec6be6c3_19 e :=
  event_iff check_93b9ec6be6c3_19 e
example : tests check_93b9ec6be6c3_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十五条（节选）　城市排水设施养护管理单位，应当保持设施完好，
正向行为及其限定核对
-/
def check_9ed1898c7425_15 : Rule :=
  ⟨"城市排水设施养护管理单位，", .duty, none, "保持", "设施完好"⟩
theorem rule_9ed1898c7425_15 (e : Evidence) :
    review check_9ed1898c7425_15 e = .fulfilled ∨ review check_9ed1898c7425_15 e = .exercised ∨
      review check_9ed1898c7425_15 e = .prohibited ↔ occurred check_9ed1898c7425_15 e :=
  event_iff check_9ed1898c7425_15 e
example : tests check_9ed1898c7425_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十七条（节选）　城市排水设施养护管理单位，应当做好城市防洪沟渠、坑塘的清淤、清障和维修工作，
正向行为及其限定核对
-/
def check_9ed1898c7425_17 : Rule :=
  ⟨"城市排水设施养护管理单位，", .duty, none, "做好", "城市防洪沟渠、坑塘的清淤、清障和维修工作"⟩
theorem rule_9ed1898c7425_17 (e : Evidence) :
    review check_9ed1898c7425_17 e = .fulfilled ∨ review check_9ed1898c7425_17 e = .exercised ∨
      review check_9ed1898c7425_17 e = .prohibited ↔ occurred check_9ed1898c7425_17 e :=
  event_iff check_9ed1898c7425_17 e
example : tests check_9ed1898c7425_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第七条（节选）　政府投资项目应当纳入国民经济和社会发展计划，
正向行为及其限定核对
-/
def check_7af87f512e5e_7 : Rule :=
  ⟨"政府投资项目", .duty, none, "纳入", "国民经济和社会发展计划"⟩
theorem rule_7af87f512e5e_7 (e : Evidence) :
    review check_7af87f512e5e_7 e = .fulfilled ∨ review check_7af87f512e5e_7 e = .exercised ∨
      review check_7af87f512e5e_7 e = .prohibited ↔ occurred check_7af87f512e5e_7 e :=
  event_iff check_7af87f512e5e_7 e
example : tests check_7af87f512e5e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第三十五条（节选）　各县（市）、吉利区可以参照执行本条例。
可选行为及其限定核对
-/
def check_7af87f512e5e_35 : Rule :=
  ⟨"各县（市）、吉利区", .option, none, "参照", "执行本条例"⟩
theorem rule_7af87f512e5e_35 (e : Evidence) :
    review check_7af87f512e5e_35 e = .fulfilled ∨ review check_7af87f512e5e_35 e = .exercised ∨
      review check_7af87f512e5e_35 e = .prohibited ↔ occurred check_7af87f512e5e_35 e :=
  event_iff check_7af87f512e5e_35 e
example : tests check_7af87f512e5e_35 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十八条（节选）　市、县（市、区）人民政府和有关部门对法制宣传教育工作成绩显著的地区、单位和个人，应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_745bc3093c10_18 : Rule :=
  ⟨"市、县（市、区）人民政府和有关部门对法制宣传教育工作成绩显著的地区、单位和个人，", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_745bc3093c10_18 (e : Evidence) :
    review check_745bc3093c10_18 e = .fulfilled ∨ review check_745bc3093c10_18 e = .exercised ∨
      review check_745bc3093c10_18 e = .prohibited ↔ occurred check_745bc3093c10_18 e :=
  event_iff check_745bc3093c10_18 e
example : tests check_745bc3093c10_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第七条（节选）　公园的发展应当体现公益性质，
正向行为及其限定核对
-/
def check_2c8faa8e105d_7 : Rule :=
  ⟨"公园的发展", .duty, none, "体现", "公益性质"⟩
theorem rule_2c8faa8e105d_7 (e : Evidence) :
    review check_2c8faa8e105d_7 e = .fulfilled ∨ review check_2c8faa8e105d_7 e = .exercised ∨
      review check_2c8faa8e105d_7 e = .prohibited ↔ occurred check_2c8faa8e105d_7 e :=
  event_iff check_2c8faa8e105d_7 e
example : tests check_2c8faa8e105d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三十五条（节选）　市水行政主管部门、园林行政主管部门和公园沿线各区人民政府，应当做好水安全宣传教育工作，
正向行为及其限定核对
-/
def check_2c8faa8e105d_35 : Rule :=
  ⟨"市水行政主管部门、园林行政主管部门和公园沿线各区人民政府，", .duty, none, "做好", "水安全宣传教育工作"⟩
theorem rule_2c8faa8e105d_35 (e : Evidence) :
    review check_2c8faa8e105d_35 e = .fulfilled ∨ review check_2c8faa8e105d_35 e = .exercised ∨
      review check_2c8faa8e105d_35 e = .prohibited ↔ occurred check_2c8faa8e105d_35 e :=
  event_iff check_2c8faa8e105d_35 e
example : tests check_2c8faa8e105d_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三十九条（节选）　市园林行政主管部门、水行政主管部门可以分别委托公园管理机构和河道管理机构实施本条例规定的行政处罚。
可选行为及其限定核对
-/
def check_2c8faa8e105d_39 : Rule :=
  ⟨"市园林行政主管部门、水行政主管部门", .option, (some "分别"), "委托", "公园管理机构和河道管理机构实施本条例规定的行政处罚"⟩
theorem rule_2c8faa8e105d_39 (e : Evidence) :
    review check_2c8faa8e105d_39 e = .fulfilled ∨ review check_2c8faa8e105d_39 e = .exercised ∨
      review check_2c8faa8e105d_39 e = .prohibited ↔ occurred check_2c8faa8e105d_39 e :=
  event_iff check_2c8faa8e105d_39 e
example : tests check_2c8faa8e105d_39 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十三条（节选）　在道路两侧和隔离带上种植树木、其他植物或者设置广告牌、管线以及各种售货亭、书报亭、其他建构筑物等，不得遮挡路灯、交通信号灯、交通标志，
禁止行为与对象同案核对
-/
def check_1a070ede4f66_13 : Rule :=
  ⟨"在道路两侧和隔离带上种植树木、其他植物或者设置广告牌、管线以及各种售货亭、书报亭、其他建构筑物等，", .ban, none, "遮挡", "路灯、交通信号灯、交通标志"⟩
theorem rule_1a070ede4f66_13 (e : Evidence) :
    review check_1a070ede4f66_13 e = .fulfilled ∨ review check_1a070ede4f66_13 e = .exercised ∨
      review check_1a070ede4f66_13 e = .prohibited ↔ occurred check_1a070ede4f66_13 e :=
  event_iff check_1a070ede4f66_13 e
example : tests check_1a070ede4f66_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第八条（节选）　各级人民政府及其文物、教育等部门以及报刊、广播、电视、网络等媒体，应当加强本条例的宣传教育工作，
正向行为及其限定核对
-/
def check_662c775b5d3c_8 : Rule :=
  ⟨"各级人民政府及其文物、教育等部门以及报刊、广播、电视、网络等媒体，", .duty, none, "加强", "本条例的宣传教育工作"⟩
theorem rule_662c775b5d3c_8 (e : Evidence) :
    review check_662c775b5d3c_8 e = .fulfilled ∨ review check_662c775b5d3c_8 e = .exercised ∨
      review check_662c775b5d3c_8 e = .prohibited ↔ occurred check_662c775b5d3c_8 e :=
  event_iff check_662c775b5d3c_8 e
example : tests check_662c775b5d3c_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第九条（节选）　编制供热专项规划，应当体现城乡统筹、节能减排、科学配置热源、长远与近期相结合的要求，
正向行为及其限定核对
-/
def check_1a591a385af0_9 : Rule :=
  ⟨"编制供热专项规划，", .duty, none, "体现", "城乡统筹、节能减排、科学配置热源、长远与近期相结合的要求"⟩
theorem rule_1a591a385af0_9 (e : Evidence) :
    review check_1a591a385af0_9 e = .fulfilled ∨ review check_1a591a385af0_9 e = .exercised ∨
      review check_1a591a385af0_9 e = .prohibited ↔ occurred check_1a591a385af0_9 e :=
  event_iff check_1a591a385af0_9 e
example : tests check_1a591a385af0_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十八条（节选）　对非物质文化遗产代表性项目的利用，应当尊重其真实性、文化内涵及自然演变进程，
正向行为及其限定核对
-/
def check_aef6dd94e169_18 : Rule :=
  ⟨"对非物质文化遗产代表性项目的利用，", .duty, none, "尊重", "其真实性、文化内涵及自然演变进程"⟩
theorem rule_aef6dd94e169_18 (e : Evidence) :
    review check_aef6dd94e169_18 e = .fulfilled ∨ review check_aef6dd94e169_18 e = .exercised ∨
      review check_aef6dd94e169_18 e = .prohibited ↔ occurred check_aef6dd94e169_18 e :=
  event_iff check_aef6dd94e169_18 e
example : tests check_aef6dd94e169_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
