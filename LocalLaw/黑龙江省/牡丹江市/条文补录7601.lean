import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_6a4070e826e5_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_6a4070e826e5_5 (e : Evidence) :
    review check_6a4070e826e5_5 e = .fulfilled ∨ review check_6a4070e826e5_5 e = .exercised ∨
      review check_6a4070e826e5_5 e = .prohibited ↔ occurred check_6a4070e826e5_5 e :=
  event_iff check_6a4070e826e5_5 e
example : tests check_6a4070e826e5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_6a4070e826e5_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_6a4070e826e5_6 (e : Evidence) :
    review check_6a4070e826e5_6 e = .fulfilled ∨ review check_6a4070e826e5_6 e = .exercised ∨
      review check_6a4070e826e5_6 e = .prohibited ↔ occurred check_6a4070e826e5_6 e :=
  event_iff check_6a4070e826e5_6 e
example : tests check_6a4070e826e5_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_6a4070e826e5_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_6a4070e826e5_9 (e : Evidence) :
    review check_6a4070e826e5_9 e = .fulfilled ∨ review check_6a4070e826e5_9 e = .exercised ∨
      review check_6a4070e826e5_9 e = .prohibited ↔ occurred check_6a4070e826e5_9 e :=
  event_iff check_6a4070e826e5_9 e
example : tests check_6a4070e826e5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十条（节选）　地方立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_6a4070e826e5_10 : Rule :=
  ⟨"地方立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_6a4070e826e5_10 (e : Evidence) :
    review check_6a4070e826e5_10 e = .fulfilled ∨ review check_6a4070e826e5_10 e = .exercised ∨
      review check_6a4070e826e5_10 e = .prohibited ↔ occurred check_6a4070e826e5_10 e :=
  event_iff check_6a4070e826e5_10 e
example : tests check_6a4070e826e5_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第十一条（节选）　首次业主大会会议应当讨论表决管理规约、业主大会议事规则，
正向行为及其限定核对
-/
def check_e0f78c6b535f_11 : Rule :=
  ⟨"首次业主大会会议", .duty, none, "讨论", "表决管理规约、业主大会议事规则"⟩
theorem rule_e0f78c6b535f_11 (e : Evidence) :
    review check_e0f78c6b535f_11 e = .fulfilled ∨ review check_e0f78c6b535f_11 e = .exercised ∨
      review check_e0f78c6b535f_11 e = .prohibited ↔ occurred check_e0f78c6b535f_11 e :=
  event_iff check_e0f78c6b535f_11 e
example : tests check_e0f78c6b535f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十五条（节选）　城市绿化应当科学选择绿化树种草种，
正向行为及其限定核对
-/
def check_cbc12a4c2d66_15 : Rule :=
  ⟨"城市绿化", .duty, (some "科学"), "选择", "绿化树种草种"⟩
theorem rule_cbc12a4c2d66_15 (e : Evidence) :
    review check_cbc12a4c2d66_15 e = .fulfilled ∨ review check_cbc12a4c2d66_15 e = .exercised ∨
      review check_cbc12a4c2d66_15 e = .prohibited ↔ occurred check_cbc12a4c2d66_15 e :=
  event_iff check_cbc12a4c2d66_15 e
example : tests check_cbc12a4c2d66_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十八条（节选）　开发利用城市绿地地下空间，不得改变绿化用地性质，
禁止行为与对象同案核对
-/
def check_cbc12a4c2d66_18 : Rule :=
  ⟨"开发利用城市绿地地下空间，", .ban, none, "改变", "绿化用地性质"⟩
theorem rule_cbc12a4c2d66_18 (e : Evidence) :
    review check_cbc12a4c2d66_18 e = .fulfilled ∨ review check_cbc12a4c2d66_18 e = .exercised ∨
      review check_cbc12a4c2d66_18 e = .prohibited ↔ occurred check_cbc12a4c2d66_18 e :=
  event_iff check_cbc12a4c2d66_18 e
example : tests check_cbc12a4c2d66_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第七条（节选）　国家机关、企事业单位、社会团体、其他组织和个人应当结合自身实际积极参与文明行为促进工作。
正向行为及其限定核对
-/
def check_dddb7f1c173c_7 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、其他组织和个人", .duty, none, "结合", "自身实际积极参与文明行为促进工作"⟩
theorem rule_dddb7f1c173c_7 (e : Evidence) :
    review check_dddb7f1c173c_7 e = .fulfilled ∨ review check_dddb7f1c173c_7 e = .exercised ∨
      review check_dddb7f1c173c_7 e = .prohibited ↔ occurred check_dddb7f1c173c_7 e :=
  event_iff check_dddb7f1c173c_7 e
example : tests check_dddb7f1c173c_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十七条（节选）　博物馆、纪念馆、陈列馆、档案馆、图书馆等收藏研究机构应当利用红色文化遗存举办专题陈列展览。
正向行为及其限定核对
-/
def check_a2f0d393d55a_27 : Rule :=
  ⟨"博物馆、纪念馆、陈列馆、档案馆、图书馆等收藏研究机构", .duty, none, "利用", "红色文化遗存举办专题陈列展览"⟩
theorem rule_a2f0d393d55a_27 (e : Evidence) :
    review check_a2f0d393d55a_27 e = .fulfilled ∨ review check_a2f0d393d55a_27 e = .exercised ∨
      review check_a2f0d393d55a_27 e = .prohibited ↔ occurred check_a2f0d393d55a_27 e :=
  event_iff check_a2f0d393d55a_27 e
example : tests check_a2f0d393d55a_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十四条（节选）　在镜泊湖水域经营水路运输业务，应当依法取得相关许可。
正向行为及其限定核对
-/
def check_e1e2cd7aaa95_14 : Rule :=
  ⟨"在镜泊湖水域经营水路运输业务，", .duty, (some "依法"), "取得", "相关许可"⟩
theorem rule_e1e2cd7aaa95_14 (e : Evidence) :
    review check_e1e2cd7aaa95_14 e = .fulfilled ∨ review check_e1e2cd7aaa95_14 e = .exercised ∨
      review check_e1e2cd7aaa95_14 e = .prohibited ↔ occurred check_e1e2cd7aaa95_14 e :=
  event_iff check_e1e2cd7aaa95_14 e
example : tests check_e1e2cd7aaa95_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十四条（节选）　宁安市人民政府、镜泊湖风景名胜区管理机构、镜泊湖水域港口码头（停靠点）管理单位和水利工程管理单位，应当分别组织对入湖水体、镜泊湖湖体、镜泊湖水域港口码头（停靠点）、水利工程区域的水面漂浮物和影响生态平衡的水生植物进行清理。
正向行为及其限定核对
-/
def check_7621443fc67e_24 : Rule :=
  ⟨"宁安市人民政府、镜泊湖风景名胜区管理机构、镜泊湖水域港口码头（停靠点）管理单位和水利工程管理单位，", .duty, (some "分别"), "组织", "对入湖水体、镜泊湖湖体、镜泊湖水域港口码头（停靠点）、水利工程区域的水面漂浮物和影响生态平衡的水生植物进行清理"⟩
theorem rule_7621443fc67e_24 (e : Evidence) :
    review check_7621443fc67e_24 e = .fulfilled ∨ review check_7621443fc67e_24 e = .exercised ∨
      review check_7621443fc67e_24 e = .prohibited ↔ occurred check_7621443fc67e_24 e :=
  event_iff check_7621443fc67e_24 e
example : tests check_7621443fc67e_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
