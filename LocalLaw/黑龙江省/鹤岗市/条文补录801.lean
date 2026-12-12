import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第六十六条（节选）　常务委员会法制工作机构负责地方性法规报批、公布和备案的具体工作。
直接负责事项
-/
def check_b2cfa1cf6481_66 : Rule := ⟨.direct, "常务委员会法制工作机构", "地方性法规报批、公布和备案的具体工作"⟩
theorem rule_b2cfa1cf6481_66 (x : Record) :
    assess check_b2cfa1cf6481_66 x = .missing ↔
      x.inScope check_b2cfa1cf6481_66.office check_b2cfa1cf6481_66.matter = .yes ∧
      allocation check_b2cfa1cf6481_66 x = .yes ∧ x.performed check_b2cfa1cf6481_66.office check_b2cfa1cf6481_66.matter = .no :=
  missing_iff _ _
example : tests check_b2cfa1cf6481_66 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第六条（节选）　村民委员会负责区域内人居环境卫生具体工作。
直接负责事项
-/
def check_82cd2ca53bbc_6 : Rule := ⟨.direct, "村民委员会", "区域内人居环境卫生具体工作"⟩
theorem rule_82cd2ca53bbc_6 (x : Record) :
    assess check_82cd2ca53bbc_6 x = .missing ↔
      x.inScope check_82cd2ca53bbc_6.office check_82cd2ca53bbc_6.matter = .yes ∧
      allocation check_82cd2ca53bbc_6 x = .yes ∧ x.performed check_82cd2ca53bbc_6.office check_82cd2ca53bbc_6.matter = .no :=
  missing_iff _ _
example : tests check_82cd2ca53bbc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三条（节选）　市城乡规划主管部门负责本市的城乡规划管理工作。
直接负责事项
-/
def check_f83da281729f_3 : Rule := ⟨.direct, "市城乡规划主管部门", "本市的城乡规划管理工作"⟩
theorem rule_f83da281729f_3 (x : Record) :
    assess check_f83da281729f_3 x = .missing ↔
      x.inScope check_f83da281729f_3.office check_f83da281729f_3.matter = .yes ∧
      allocation check_f83da281729f_3 x = .yes ∧ x.performed check_f83da281729f_3.office check_f83da281729f_3.matter = .no :=
  missing_iff _ _
example : tests check_f83da281729f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第三条（节选）　市、县供热主管部门负责本行政区域内供热用热以及相关活动的管理工作。
直接负责事项
-/
def check_1231b0edbeaa_3 : Rule := ⟨.direct, "市、县供热主管部门", "本行政区域内供热用热以及相关活动的管理工作"⟩
theorem rule_1231b0edbeaa_3 (x : Record) :
    assess check_1231b0edbeaa_3 x = .missing ↔
      x.inScope check_1231b0edbeaa_3.office check_1231b0edbeaa_3.matter = .yes ∧
      allocation check_1231b0edbeaa_3 x = .yes ∧ x.performed check_1231b0edbeaa_3.office check_1231b0edbeaa_3.matter = .no :=
  missing_iff _ _
example : tests check_1231b0edbeaa_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第五条（节选）　县（区）城市公厕行政主管部门负责本辖区内的城市公厕监督管理工作。
直接负责事项
-/
def check_1f9db7944e8a_5 : Rule := ⟨.direct, "县（区）城市公厕行政主管部门", "本辖区内的城市公厕监督管理工作"⟩
theorem rule_1f9db7944e8a_5 (x : Record) :
    assess check_1f9db7944e8a_5 x = .missing ↔
      x.inScope check_1f9db7944e8a_5.office check_1f9db7944e8a_5.matter = .yes ∧
      allocation check_1f9db7944e8a_5 x = .yes ∧ x.performed check_1f9db7944e8a_5.office check_1f9db7944e8a_5.matter = .no :=
  missing_iff _ _
example : tests check_1f9db7944e8a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第三条（节选）　市、县（区）人民政府负责本行政区域内的居民住宅区消防工作。
直接负责事项
-/
def check_c95a34ffa890_3 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内的居民住宅区消防工作"⟩
theorem rule_c95a34ffa890_3 (x : Record) :
    assess check_c95a34ffa890_3 x = .missing ↔
      x.inScope check_c95a34ffa890_3.office check_c95a34ffa890_3.matter = .yes ∧
      allocation check_c95a34ffa890_3 x = .yes ∧ x.performed check_c95a34ffa890_3.office check_c95a34ffa890_3.matter = .no :=
  missing_iff _ _
example : tests check_c95a34ffa890_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第五条（节选）　市、县（区）人民政府公安机关负责灭火救援行动现场及周边道路的交通管制、指挥、疏导工作；
直接负责事项
-/
def check_c95a34ffa890_5 : Rule := ⟨.direct, "市、县（区）人民政府公安机关", "灭火救援行动现场及周边道路的交通管制、指挥、疏导工作"⟩
theorem rule_c95a34ffa890_5 (x : Record) :
    assess check_c95a34ffa890_5 x = .missing ↔
      x.inScope check_c95a34ffa890_5.office check_c95a34ffa890_5.matter = .yes ∧
      allocation check_c95a34ffa890_5 x = .yes ∧ x.performed check_c95a34ffa890_5.office check_c95a34ffa890_5.matter = .no :=
  missing_iff _ _
example : tests check_c95a34ffa890_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第七条（节选）　市市容环境卫生主管部门负责全市建筑垃圾管理的统筹规划、综合协调、督促指导和监督检查等工作。
直接负责事项
-/
def check_2c926536c027_7 : Rule := ⟨.direct, "市市容环境卫生主管部门", "全市建筑垃圾管理的统筹规划、综合协调、督促指导和监督检查等工作"⟩
theorem rule_2c926536c027_7 (x : Record) :
    assess check_2c926536c027_7 x = .missing ↔
      x.inScope check_2c926536c027_7.office check_2c926536c027_7.matter = .yes ∧
      allocation check_2c926536c027_7 x = .yes ∧ x.performed check_2c926536c027_7.office check_2c926536c027_7.matter = .no :=
  missing_iff _ _
example : tests check_2c926536c027_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内餐厨垃圾管理工作的领导和组织协调。
直接负责事项
-/
def check_98797d239613_4 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内餐厨垃圾管理工作的领导和组织协调"⟩
theorem rule_98797d239613_4 (x : Record) :
    assess check_98797d239613_4 x = .missing ↔
      x.inScope check_98797d239613_4.office check_98797d239613_4.matter = .yes ∧
      allocation check_98797d239613_4 x = .yes ∧ x.performed check_98797d239613_4.office check_98797d239613_4.matter = .no :=
  missing_iff _ _
example : tests check_98797d239613_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第五条（节选）　市生态环境行政主管部门负责饮用水水源保护的统一监督管理。
直接负责事项
-/
def check_3fd96715f185_5 : Rule := ⟨.direct, "市生态环境行政主管部门", "饮用水水源保护的统一监督管理"⟩
theorem rule_3fd96715f185_5 (x : Record) :
    assess check_3fd96715f185_5 x = .missing ↔
      x.inScope check_3fd96715f185_5.office check_3fd96715f185_5.matter = .yes ∧
      allocation check_3fd96715f185_5 x = .yes ∧ x.performed check_3fd96715f185_5.office check_3fd96715f185_5.matter = .no :=
  missing_iff _ _
example : tests check_3fd96715f185_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
