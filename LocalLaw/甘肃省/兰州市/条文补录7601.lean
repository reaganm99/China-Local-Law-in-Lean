import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十条（节选）　城市建成区禁止新建以原煤为燃料的供热锅炉房，
禁止行为与对象同案核对
-/
def check_196f303b1151_10 : Rule :=
  ⟨"城市建成区", .ban, none, "新建", "以原煤为燃料的供热锅炉房"⟩
theorem rule_196f303b1151_10 (e : Evidence) :
    review check_196f303b1151_10 e = .fulfilled ∨ review check_196f303b1151_10 e = .exercised ∨
      review check_196f303b1151_10 e = .prohibited ↔ occurred check_196f303b1151_10 e :=
  event_iff check_196f303b1151_10 e
example : tests check_196f303b1151_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十三条（节选）　自然资源行政主管部门在审批建设项目用地时，应当保证配套建设供热设施或者预留供热设施建设用地，
正向行为及其限定核对
-/
def check_196f303b1151_13 : Rule :=
  ⟨"自然资源行政主管部门在审批建设项目用地时，", .duty, none, "保证", "配套建设供热设施或者预留供热设施建设用地"⟩
theorem rule_196f303b1151_13 (e : Evidence) :
    review check_196f303b1151_13 e = .fulfilled ∨ review check_196f303b1151_13 e = .exercised ∨
      review check_196f303b1151_13 e = .prohibited ↔ occurred check_196f303b1151_13 e :=
  event_iff check_196f303b1151_13 e
example : tests check_196f303b1151_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第八条（节选）　地方性法规应当符合精细化立法的要求，
正向行为及其限定核对
-/
def check_e40e3e9871ba_8 : Rule :=
  ⟨"地方性法规", .duty, none, "符合", "精细化立法的要求"⟩
theorem rule_e40e3e9871ba_8 (e : Evidence) :
    review check_e40e3e9871ba_8 e = .fulfilled ∨ review check_e40e3e9871ba_8 e = .exercised ∨
      review check_e40e3e9871ba_8 e = .prohibited ↔ occurred check_e40e3e9871ba_8 e :=
  event_iff check_e40e3e9871ba_8 e
example : tests check_e40e3e9871ba_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十二条（节选）　市人民代表大会常务委员会有关工作机构应当做好法规草案议案的督促报送、资料接受和调研论证工作。
正向行为及其限定核对
-/
def check_e40e3e9871ba_22 : Rule :=
  ⟨"市人民代表大会常务委员会有关工作机构", .duty, none, "做好", "法规草案议案的督促报送、资料接受和调研论证工作"⟩
theorem rule_e40e3e9871ba_22 (e : Evidence) :
    review check_e40e3e9871ba_22 e = .fulfilled ∨ review check_e40e3e9871ba_22 e = .exercised ∨
      review check_e40e3e9871ba_22 e = .prohibited ↔ occurred check_e40e3e9871ba_22 e :=
  event_iff check_e40e3e9871ba_22 e
example : tests check_e40e3e9871ba_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十九条（节选）　利用公共汽车客运设施和车辆发布广告的，不得覆盖站牌标识和车辆运行标识，
禁止行为与对象同案核对
-/
def check_22902c37acd9_19 : Rule :=
  ⟨"利用公共汽车客运设施和车辆发布广告的，", .ban, none, "覆盖", "站牌标识和车辆运行标识"⟩
theorem rule_22902c37acd9_19 (e : Evidence) :
    review check_22902c37acd9_19 e = .fulfilled ∨ review check_22902c37acd9_19 e = .exercised ∨
      review check_22902c37acd9_19 e = .prohibited ↔ occurred check_22902c37acd9_19 e :=
  event_iff check_22902c37acd9_19 e
example : tests check_22902c37acd9_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十九条（节选）　经批准临时占用绿地的单位和个人，必须服从绿地管理单位的管理，
正向行为及其限定核对
-/
def check_ea376b4fdee0_19 : Rule :=
  ⟨"经批准临时占用绿地的单位和个人，", .duty, none, "服从", "绿地管理单位的管理"⟩
theorem rule_ea376b4fdee0_19 (e : Evidence) :
    review check_ea376b4fdee0_19 e = .fulfilled ∨ review check_ea376b4fdee0_19 e = .exercised ∨
      review check_ea376b4fdee0_19 e = .prohibited ↔ occurred check_ea376b4fdee0_19 e :=
  event_iff check_ea376b4fdee0_19 e
example : tests check_ea376b4fdee0_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第八条（节选）　居民委员会、村民委员会应当协助人民政府及其有关部门组织开展城市安全发展宣传、教育活动，
正向行为及其限定核对
-/
def check_8329ec8dcfcf_8 : Rule :=
  ⟨"居民委员会、村民委员会", .duty, none, "协助", "人民政府及其有关部门组织开展城市安全发展宣传、教育活动"⟩
theorem rule_8329ec8dcfcf_8 (e : Evidence) :
    review check_8329ec8dcfcf_8 e = .fulfilled ∨ review check_8329ec8dcfcf_8 e = .exercised ∨
      review check_8329ec8dcfcf_8 e = .prohibited ↔ occurred check_8329ec8dcfcf_8 e :=
  event_iff check_8329ec8dcfcf_8 e
example : tests check_8329ec8dcfcf_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第二十三条（节选）　在本市行政区域内从事客运出租汽车服务的驾驶员，应当依法取得客运出租汽车驾驶员从业资格证。
正向行为及其限定核对
-/
def check_b5f79c8eeb78_23 : Rule :=
  ⟨"在本市行政区域内从事客运出租汽车服务的驾驶员，", .duty, (some "依法"), "取得", "客运出租汽车驾驶员从业资格证"⟩
theorem rule_b5f79c8eeb78_23 (e : Evidence) :
    review check_b5f79c8eeb78_23 e = .fulfilled ∨ review check_b5f79c8eeb78_23 e = .exercised ∨
      review check_b5f79c8eeb78_23 e = .prohibited ↔ occurred check_b5f79c8eeb78_23 e :=
  event_iff check_b5f79c8eeb78_23 e
example : tests check_b5f79c8eeb78_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十五条（节选）　城市道路应当保持平整完好。
正向行为及其限定核对
-/
def check_2d08586e9de8_25 : Rule :=
  ⟨"城市道路", .duty, none, "保持", "平整完好"⟩
theorem rule_2d08586e9de8_25 (e : Evidence) :
    review check_2d08586e9de8_25 e = .fulfilled ∨ review check_2d08586e9de8_25 e = .exercised ∨
      review check_2d08586e9de8_25 e = .prohibited ↔ occurred check_2d08586e9de8_25 e :=
  event_iff check_2d08586e9de8_25 e
example : tests check_2d08586e9de8_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十六条（节选）　市政设施行政主管部门或者市政设施维护管理机构应当加强对施工现场的日常巡检，
正向行为及其限定核对
-/
def check_2d08586e9de8_36 : Rule :=
  ⟨"市政设施行政主管部门或者市政设施维护管理机构", .duty, none, "加强", "对施工现场的日常巡检"⟩
theorem rule_2d08586e9de8_36 (e : Evidence) :
    review check_2d08586e9de8_36 e = .fulfilled ∨ review check_2d08586e9de8_36 e = .exercised ∨
      review check_2d08586e9de8_36 e = .prohibited ↔ occurred check_2d08586e9de8_36 e :=
  event_iff check_2d08586e9de8_36 e
example : tests check_2d08586e9de8_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四十条（节选）　在人工影响天气作业环境规定范围内，任何单位和个人不得侵占作业场地，
禁止行为与对象同案核对
-/
def check_dd3e8bf2a08b_40 : Rule :=
  ⟨"在人工影响天气作业环境规定范围内，任何单位和个人", .ban, none, "侵占", "作业场地"⟩
theorem rule_dd3e8bf2a08b_40 (e : Evidence) :
    review check_dd3e8bf2a08b_40 e = .fulfilled ∨ review check_dd3e8bf2a08b_40 e = .exercised ∨
      review check_dd3e8bf2a08b_40 e = .prohibited ↔ occurred check_dd3e8bf2a08b_40 e :=
  event_iff check_dd3e8bf2a08b_40 e
example : tests check_dd3e8bf2a08b_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十三条（节选）　修建与通航有关的设施或者治理河道、引水灌溉，应当符合国家内河通航标准和技术要求，
正向行为及其限定核对
-/
def check_4f5ac9f18c67_13 : Rule :=
  ⟨"修建与通航有关的设施或者治理河道、引水灌溉，", .duty, none, "符合", "国家内河通航标准和技术要求"⟩
theorem rule_4f5ac9f18c67_13 (e : Evidence) :
    review check_4f5ac9f18c67_13 e = .fulfilled ∨ review check_4f5ac9f18c67_13 e = .exercised ∨
      review check_4f5ac9f18c67_13 e = .prohibited ↔ occurred check_4f5ac9f18c67_13 e :=
  event_iff check_4f5ac9f18c67_13 e
example : tests check_4f5ac9f18c67_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十二条（节选）　国土空间规划确定的轨道交通及配套设施用地，未经法定程序不得改变用途。
禁止行为与对象同案核对
-/
def check_2472ad7ec116_12 : Rule :=
  ⟨"国土空间规划确定的轨道交通及配套设施用地，未经法定程序", .ban, none, "改变", "用途"⟩
theorem rule_2472ad7ec116_12 (e : Evidence) :
    review check_2472ad7ec116_12 e = .fulfilled ∨ review check_2472ad7ec116_12 e = .exercised ∨
      review check_2472ad7ec116_12 e = .prohibited ↔ occurred check_2472ad7ec116_12 e :=
  event_iff check_2472ad7ec116_12 e
example : tests check_2472ad7ec116_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
