import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第十条（节选）　旧城区改造应当符合中小学校、幼儿园布局规划，
正向行为及其限定核对
-/
def check_190ef75e96d2_10 : Rule :=
  ⟨"旧城区改造", .duty, none, "符合", "中小学校、幼儿园布局规划"⟩
theorem rule_190ef75e96d2_10 (e : Evidence) :
    review check_190ef75e96d2_10 e = .fulfilled ∨ review check_190ef75e96d2_10 e = .exercised ∨
      review check_190ef75e96d2_10 e = .prohibited ↔ occurred check_190ef75e96d2_10 e :=
  event_iff check_190ef75e96d2_10 e
example : tests check_190ef75e96d2_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第十六条（节选）　各种机动车辆应当保持车容整洁，
正向行为及其限定核对
-/
def check_3e99cd823179_16 : Rule :=
  ⟨"各种机动车辆", .duty, none, "保持", "车容整洁"⟩
theorem rule_3e99cd823179_16 (e : Evidence) :
    review check_3e99cd823179_16 e = .fulfilled ∨ review check_3e99cd823179_16 e = .exercised ∨
      review check_3e99cd823179_16 e = .prohibited ↔ occurred check_3e99cd823179_16 e :=
  event_iff check_3e99cd823179_16 e
example : tests check_3e99cd823179_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第五条（节选）　城市绿化行政主管部门或者园林绿化管理机构应当加强城市绿化的科学研究，
正向行为及其限定核对
-/
def check_2aa627e0ad32_5 : Rule :=
  ⟨"城市绿化行政主管部门或者园林绿化管理机构", .duty, none, "加强", "城市绿化的科学研究"⟩
theorem rule_2aa627e0ad32_5 (e : Evidence) :
    review check_2aa627e0ad32_5 e = .fulfilled ∨ review check_2aa627e0ad32_5 e = .exercised ∨
      review check_2aa627e0ad32_5 e = .prohibited ↔ occurred check_2aa627e0ad32_5 e :=
  event_iff check_2aa627e0ad32_5 e
example : tests check_2aa627e0ad32_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十四条（节选）　在市人民政府划定的区域内，提供饮食、洗浴、住宿等服务的单位及其他生产经营者，应当使用天然气、液化石油气、电或者其他清洁能源。
正向行为及其限定核对
-/
def check_3c1549533e0f_14 : Rule :=
  ⟨"在市人民政府划定的区域内，提供饮食、洗浴、住宿等服务的单位及其他生产经营者，", .duty, none, "使用", "天然气、液化石油气、电或者其他清洁能源"⟩
theorem rule_3c1549533e0f_14 (e : Evidence) :
    review check_3c1549533e0f_14 e = .fulfilled ∨ review check_3c1549533e0f_14 e = .exercised ∨
      review check_3c1549533e0f_14 e = .prohibited ↔ occurred check_3c1549533e0f_14 e :=
  event_iff check_3c1549533e0f_14 e
example : tests check_3c1549533e0f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
