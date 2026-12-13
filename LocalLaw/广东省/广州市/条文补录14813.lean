import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二十七条（节选）　一般管理区内的犬只，不得进入严格管理区。
禁止行为与对象同案核对
-/
def check_c559b71113f0_27 : Rule :=
  ⟨"一般管理区内的犬只，", .ban, none, "进入", "严格管理区"⟩
theorem rule_c559b71113f0_27 (e : Evidence) :
    review check_c559b71113f0_27 e = .fulfilled ∨ review check_c559b71113f0_27 e = .exercised ∨
      review check_c559b71113f0_27 e = .prohibited ↔ occurred check_c559b71113f0_27 e :=
  event_iff check_c559b71113f0_27 e
example : tests check_c559b71113f0_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第六条（节选）　房地产中介服务机构和人员可以依法组织行业协会，
可选行为及其限定核对
-/
def check_b8ecd6139c28_6 : Rule :=
  ⟨"房地产中介服务机构和人员", .option, (some "依法"), "组织", "行业协会"⟩
theorem rule_b8ecd6139c28_6 (e : Evidence) :
    review check_b8ecd6139c28_6 e = .fulfilled ∨ review check_b8ecd6139c28_6 e = .exercised ∨
      review check_b8ecd6139c28_6 e = .prohibited ↔ occurred check_b8ecd6139c28_6 e :=
  event_iff check_b8ecd6139c28_6 e
example : tests check_b8ecd6139c28_6 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第六条（节选）　旅馆、宾馆、酒店、招待所、培训中心、度假村等提供住宿休息服务的经营场所，应当设置无烟客房或者无烟楼层，
正向行为及其限定核对
-/
def check_6da637f67460_6 : Rule :=
  ⟨"旅馆、宾馆、酒店、招待所、培训中心、度假村等提供住宿休息服务的经营场所，", .duty, none, "设置", "无烟客房或者无烟楼层"⟩
theorem rule_6da637f67460_6 (e : Evidence) :
    review check_6da637f67460_6 e = .fulfilled ∨ review check_6da637f67460_6 e = .exercised ∨
      review check_6da637f67460_6 e = .prohibited ↔ occurred check_6da637f67460_6 e :=
  event_iff check_6da637f67460_6 e
example : tests check_6da637f67460_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十五条（节选）　市、区人民政府应当保障红树林建设和管护资金，
正向行为及其限定核对
-/
def check_67d15eb20b3b_25 : Rule :=
  ⟨"市、区人民政府", .duty, none, "保障", "红树林建设和管护资金"⟩
theorem rule_67d15eb20b3b_25 (e : Evidence) :
    review check_67d15eb20b3b_25 e = .fulfilled ∨ review check_67d15eb20b3b_25 e = .exercised ∨
      review check_67d15eb20b3b_25 e = .prohibited ↔ occurred check_67d15eb20b3b_25 e :=
  event_iff check_67d15eb20b3b_25 e
example : tests check_67d15eb20b3b_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
