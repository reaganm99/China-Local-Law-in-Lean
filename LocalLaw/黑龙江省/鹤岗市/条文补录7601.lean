import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_b2cfa1cf6481_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_b2cfa1cf6481_5 (e : Evidence) :
    review check_b2cfa1cf6481_5 e = .fulfilled ∨ review check_b2cfa1cf6481_5 e = .exercised ∨
      review check_b2cfa1cf6481_5 e = .prohibited ↔ occurred check_b2cfa1cf6481_5 e :=
  event_iff check_b2cfa1cf6481_5 e
example : tests check_b2cfa1cf6481_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_b2cfa1cf6481_7 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_b2cfa1cf6481_7 (e : Evidence) :
    review check_b2cfa1cf6481_7 e = .fulfilled ∨ review check_b2cfa1cf6481_7 e = .exercised ∨
      review check_b2cfa1cf6481_7 e = .prohibited ↔ occurred check_b2cfa1cf6481_7 e :=
  event_iff check_b2cfa1cf6481_7 e
example : tests check_b2cfa1cf6481_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_b2cfa1cf6481_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_b2cfa1cf6481_9 (e : Evidence) :
    review check_b2cfa1cf6481_9 e = .fulfilled ∨ review check_b2cfa1cf6481_9 e = .exercised ∨
      review check_b2cfa1cf6481_9 e = .prohibited ↔ occurred check_b2cfa1cf6481_9 e :=
  event_iff check_b2cfa1cf6481_9 e
example : tests check_b2cfa1cf6481_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第十四条（节选）　立法经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_b2cfa1cf6481_14 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_b2cfa1cf6481_14 (e : Evidence) :
    review check_b2cfa1cf6481_14 e = .fulfilled ∨ review check_b2cfa1cf6481_14 e = .exercised ∨
      review check_b2cfa1cf6481_14 e = .prohibited ↔ occurred check_b2cfa1cf6481_14 e :=
  event_iff check_b2cfa1cf6481_14 e
example : tests check_b2cfa1cf6481_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第三十五条（节选）　市公园广场行政主管部门可以委托符合《中华人民共和国行政处罚法》规定条件的公园广场管理机构，
可选行为及其限定核对
-/
def check_2908e4d3bf54_35 : Rule :=
  ⟨"市公园广场行政主管部门", .option, none, "委托", "符合《中华人民共和国行政处罚法》规定条件的公园广场管理机构"⟩
theorem rule_2908e4d3bf54_35 (e : Evidence) :
    review check_2908e4d3bf54_35 e = .fulfilled ∨ review check_2908e4d3bf54_35 e = .exercised ∨
      review check_2908e4d3bf54_35 e = .prohibited ↔ occurred check_2908e4d3bf54_35 e :=
  event_iff check_2908e4d3bf54_35 e
example : tests check_2908e4d3bf54_35 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第十五条（节选）　湿地的管理、保护和修复情况，应当纳入领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_8b0888674abe_15 : Rule :=
  ⟨"湿地的管理、保护和修复情况，", .duty, none, "纳入", "领导干部自然资源资产离任审计"⟩
theorem rule_8b0888674abe_15 (e : Evidence) :
    review check_8b0888674abe_15 e = .fulfilled ∨ review check_8b0888674abe_15 e = .exercised ∨
      review check_8b0888674abe_15 e = .prohibited ↔ occurred check_8b0888674abe_15 e :=
  event_iff check_8b0888674abe_15 e
example : tests check_8b0888674abe_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十条（节选）　城乡规划的编制和管理应当使用国家统一坐标系统和高程系统的基础测绘资料。
正向行为及其限定核对
-/
def check_f83da281729f_10 : Rule :=
  ⟨"城乡规划的编制和管理", .duty, none, "使用", "国家统一坐标系统和高程系统的基础测绘资料"⟩
theorem rule_f83da281729f_10 (e : Evidence) :
    review check_f83da281729f_10 e = .fulfilled ∨ review check_f83da281729f_10 e = .exercised ∨
      review check_f83da281729f_10 e = .prohibited ↔ occurred check_f83da281729f_10 e :=
  event_iff check_f83da281729f_10 e
example : tests check_f83da281729f_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十条（节选）　居住小区、公共设施、商业设施等具有室外公共空间的建设项目，应当委托具有相应资质的设计单位编制景观规划设计，
正向行为及其限定核对
-/
def check_f83da281729f_20 : Rule :=
  ⟨"居住小区、公共设施、商业设施等具有室外公共空间的建设项目，", .duty, none, "委托", "具有相应资质的设计单位编制景观规划设计"⟩
theorem rule_f83da281729f_20 (e : Evidence) :
    review check_f83da281729f_20 e = .fulfilled ∨ review check_f83da281729f_20 e = .exercised ∨
      review check_f83da281729f_20 e = .prohibited ↔ occurred check_f83da281729f_20 e :=
  event_iff check_f83da281729f_20 e
example : tests check_f83da281729f_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第四条（节选）　城市公厕的管理应当体现社会主义核心价值观，
正向行为及其限定核对
-/
def check_1f9db7944e8a_4 : Rule :=
  ⟨"城市公厕的管理", .duty, none, "体现", "社会主义核心价值观"⟩
theorem rule_1f9db7944e8a_4 (e : Evidence) :
    review check_1f9db7944e8a_4 e = .fulfilled ∨ review check_1f9db7944e8a_4 e = .exercised ∨
      review check_1f9db7944e8a_4 e = .prohibited ↔ occurred check_1f9db7944e8a_4 e :=
  event_iff check_1f9db7944e8a_4 e
example : tests check_1f9db7944e8a_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十九条（节选）　供水、供电、供热部门应当保障城市公厕的水电热供应，
正向行为及其限定核对
-/
def check_1f9db7944e8a_19 : Rule :=
  ⟨"供水、供电、供热部门", .duty, none, "保障", "城市公厕的水电热供应"⟩
theorem rule_1f9db7944e8a_19 (e : Evidence) :
    review check_1f9db7944e8a_19 e = .fulfilled ∨ review check_1f9db7944e8a_19 e = .exercised ∨
      review check_1f9db7944e8a_19 e = .prohibited ↔ occurred check_1f9db7944e8a_19 e :=
  event_iff check_1f9db7944e8a_19 e
example : tests check_1f9db7944e8a_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第九条（节选）　建筑工程应当采用有利于生态环境保护的建筑设计方案、建筑和装修材料、建筑构配件及设备，
正向行为及其限定核对
-/
def check_2c926536c027_9 : Rule :=
  ⟨"建筑工程", .duty, none, "采用", "有利于生态环境保护的建筑设计方案、建筑和装修材料、建筑构配件及设备"⟩
theorem rule_2c926536c027_9 (e : Evidence) :
    review check_2c926536c027_9 e = .fulfilled ∨ review check_2c926536c027_9 e = .exercised ∨
      review check_2c926536c027_9 e = .prohibited ↔ occurred check_2c926536c027_9 e :=
  event_iff check_2c926536c027_9 e
example : tests check_2c926536c027_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第七条（节选）　从事餐厨垃圾收集、运输和处置的经营性单位，应当依法取得餐厨垃圾收集、运输、处置特许经营权。
正向行为及其限定核对
-/
def check_98797d239613_7 : Rule :=
  ⟨"从事餐厨垃圾收集、运输和处置的经营性单位，", .duty, (some "依法"), "取得", "餐厨垃圾收集、运输、处置特许经营权"⟩
theorem rule_98797d239613_7 (e : Evidence) :
    review check_98797d239613_7 e = .fulfilled ∨ review check_98797d239613_7 e = .exercised ∨
      review check_98797d239613_7 e = .prohibited ↔ occurred check_98797d239613_7 e :=
  event_iff check_98797d239613_7 e
example : tests check_98797d239613_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
