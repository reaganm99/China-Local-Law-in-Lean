import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十二条（节选）　已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
明列经办方与办理记录
-/
def check_1194d1dd4b28_12 : Rule :=
  ⟨"已建成的排放污染物的建设项目，", "县级以上人民政府", .listed, "责令拆除或者关闭"⟩
theorem rule_1194d1dd4b28_12 (e : Evidence) :
    recorded check_1194d1dd4b28_12 e = true ↔ e.inScope check_1194d1dd4b28_12.context = true ∧
      e.sameMatter = true ∧ required check_1194d1dd4b28_12 e :=
  recorded_iff check_1194d1dd4b28_12 e
example : tests check_1194d1dd4b28_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第二十条（节选）　对不符合食用安全标准的蔬菜，禁止上市，由蔬菜行政管理部门监督处理。
明列经办方与办理记录
-/
def check_5265bac1856e_20 : Rule :=
  ⟨"对不符合食用安全标准的蔬菜，禁止上市，", "蔬菜行政管理部门", .listed, "监督处理"⟩
theorem rule_5265bac1856e_20 (e : Evidence) :
    recorded check_5265bac1856e_20 e = true ↔ e.inScope check_5265bac1856e_20.context = true ∧
      e.sameMatter = true ∧ required check_5265bac1856e_20 e :=
  recorded_iff check_5265bac1856e_20 e
example : tests check_5265bac1856e_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第三十一条（节选）　受援人以不正当手段获得法律援助的，由法律援助机构责令其支付应当承担的法律服务费用。
明列经办方与办理记录
-/
def check_750fb3fb3356_31 : Rule :=
  ⟨"受援人以不正当手段获得法律援助的，", "法律援助机构", .listed, "责令其支付应当承担的法律服务费用"⟩
theorem rule_750fb3fb3356_31 (e : Evidence) :
    recorded check_750fb3fb3356_31 e = true ↔ e.inScope check_750fb3fb3356_31.context = true ∧
      e.sameMatter = true ∧ required check_750fb3fb3356_31 e :=
  recorded_iff check_750fb3fb3356_31 e
example : tests check_750fb3fb3356_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第六条（节选）　对在促进高新技术发展工作中做出突出贡献的单位和个人，由县级以上人民政府及其有关部门给予表彰和奖励。
明列经办方与办理记录
-/
def check_416b856e0530_6 : Rule :=
  ⟨"对在促进高新技术发展工作中做出突出贡献的单位和个人，", "县级以上人民政府及其有关部门", .listed, "给予表彰和奖励"⟩
theorem rule_416b856e0530_6 (e : Evidence) :
    recorded check_416b856e0530_6 e = true ↔ e.inScope check_416b856e0530_6.context = true ∧
      e.sameMatter = true ∧ required check_416b856e0530_6 e :=
  recorded_iff check_416b856e0530_6 e
example : tests check_416b856e0530_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
