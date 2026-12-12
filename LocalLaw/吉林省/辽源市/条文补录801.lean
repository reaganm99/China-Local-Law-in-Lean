import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第四条（节选）　市、县（区）人民政府农业农村主管部门负责本行政区域内农村人居环境治理的综合协调和组织推动工作。
直接负责事项
-/
def check_b3804afb5945_4 : Rule := ⟨.direct, "市、县（区）人民政府农业农村主管部门", "本行政区域内农村人居环境治理的综合协调和组织推动工作"⟩
theorem rule_b3804afb5945_4 (x : Record) :
    assess check_b3804afb5945_4 x = .missing ↔
      x.inScope check_b3804afb5945_4.office check_b3804afb5945_4.matter = .yes ∧
      allocation check_b3804afb5945_4 x = .yes ∧ x.performed check_b3804afb5945_4.office check_b3804afb5945_4.matter = .no :=
  missing_iff _ _
example : tests check_b3804afb5945_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第五条（节选）　市、县（区）城乡社区治理部门负责本行政区域内社区治理的统筹协调、综合指导和检查考核等工作。
直接负责事项
-/
def check_81363e7a7b78_5 : Rule := ⟨.direct, "市、县（区）城乡社区治理部门", "本行政区域内社区治理的统筹协调、综合指导和检查考核等工作"⟩
theorem rule_81363e7a7b78_5 (x : Record) :
    assess check_81363e7a7b78_5 x = .missing ↔
      x.inScope check_81363e7a7b78_5.office check_81363e7a7b78_5.matter = .yes ∧
      allocation check_81363e7a7b78_5 x = .yes ∧ x.performed check_81363e7a7b78_5.office check_81363e7a7b78_5.matter = .no :=
  missing_iff _ _
example : tests check_81363e7a7b78_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第五条（节选）　市城市供热主管部门负责本市市区内的城市供热管理工作。
直接负责事项
-/
def check_8899824e13c3_5 : Rule := ⟨.direct, "市城市供热主管部门", "本市市区内的城市供热管理工作"⟩
theorem rule_8899824e13c3_5 (x : Record) :
    assess check_8899824e13c3_5 x = .missing ↔
      x.inScope check_8899824e13c3_5.office check_8899824e13c3_5.matter = .yes ∧
      allocation check_8899824e13c3_5 x = .yes ∧ x.performed check_8899824e13c3_5.office check_8899824e13c3_5.matter = .no :=
  missing_iff _ _
example : tests check_8899824e13c3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第六条（节选）　市人民政府城市市容行政主管部门负责建筑外立面整洁、美观的管理和监督工作。
直接负责事项
-/
def check_6e7b49deac7d_6 : Rule := ⟨.direct, "市人民政府城市市容行政主管部门", "建筑外立面整洁、美观的管理和监督工作"⟩
theorem rule_6e7b49deac7d_6 (x : Record) :
    assess check_6e7b49deac7d_6 x = .missing ↔
      x.inScope check_6e7b49deac7d_6.office check_6e7b49deac7d_6.matter = .yes ∧
      allocation check_6e7b49deac7d_6 x = .yes ∧ x.performed check_6e7b49deac7d_6.office check_6e7b49deac7d_6.matter = .no :=
  missing_iff _ _
example : tests check_6e7b49deac7d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第五条（节选）　市环境卫生主管部门负责全市城市生活垃圾分类管理工作。
直接负责事项
-/
def check_1b2583f55ed4_5 : Rule := ⟨.direct, "市环境卫生主管部门", "全市城市生活垃圾分类管理工作"⟩
theorem rule_1b2583f55ed4_5 (x : Record) :
    assess check_1b2583f55ed4_5 x = .missing ↔
      x.inScope check_1b2583f55ed4_5.office check_1b2583f55ed4_5.matter = .yes ∧
      allocation check_1b2583f55ed4_5 x = .yes ∧ x.performed check_1b2583f55ed4_5.office check_1b2583f55ed4_5.matter = .no :=
  missing_iff _ _
example : tests check_1b2583f55ed4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第四条（节选）　市人民政府城市绿化行政主管部门负责城市规划区的城市绿化工作；
直接负责事项
-/
def check_d5bbabc1c327_4 : Rule := ⟨.direct, "市人民政府城市绿化行政主管部门", "城市规划区的城市绿化工作"⟩
theorem rule_d5bbabc1c327_4 (x : Record) :
    assess check_d5bbabc1c327_4 x = .missing ↔
      x.inScope check_d5bbabc1c327_4.office check_d5bbabc1c327_4.matter = .yes ∧
      allocation check_d5bbabc1c327_4 x = .yes ∧ x.performed check_d5bbabc1c327_4.office check_d5bbabc1c327_4.matter = .no :=
  missing_iff _ _
example : tests check_d5bbabc1c327_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第四条（节选）　市、县（区）人民政府其他有关部门、乡镇人民政府、城市街道办事处以及村民委员会在各自的职责范围内，配合体育行政主管部门做好室外公共体育设施监督管理的相关工作。
职责分工事项
-/
def check_bb748823ec89_4 : Rule := ⟨.allocated, "市、县（区）人民政府其他有关部门、乡镇人民政府、城市街道办事处以及村民委员会", "配合体育行政主管部门做好室外公共体育设施监督管理的相关工作"⟩
theorem rule_bb748823ec89_4 (x : Record) :
    assess check_bb748823ec89_4 x = .missing ↔
      x.inScope check_bb748823ec89_4.office check_bb748823ec89_4.matter = .yes ∧
      allocation check_bb748823ec89_4 x = .yes ∧ x.performed check_bb748823ec89_4.office check_bb748823ec89_4.matter = .no :=
  missing_iff _ _
example : tests check_bb748823ec89_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第七条（节选）　市、县、区人民政府水行政部门负责水源的水域、水工程、水资源、水土保持工作。
直接负责事项
-/
def check_84ac870ae1df_7 : Rule := ⟨.direct, "市、县、区人民政府水行政部门", "水源的水域、水工程、水资源、水土保持工作"⟩
theorem rule_84ac870ae1df_7 (x : Record) :
    assess check_84ac870ae1df_7 x = .missing ↔
      x.inScope check_84ac870ae1df_7.office check_84ac870ae1df_7.matter = .yes ∧
      allocation check_84ac870ae1df_7 x = .yes ∧ x.performed check_84ac870ae1df_7.office check_84ac870ae1df_7.matter = .no :=
  missing_iff _ _
example : tests check_84ac870ae1df_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第六条（节选）　市、梅花鹿产业发展重点县（区）人民政府梅花鹿产业主管部门负责本行政区域内梅花鹿产业发展工作。
直接负责事项
-/
def check_4376fc22870e_6 : Rule := ⟨.direct, "市、梅花鹿产业发展重点县（区）人民政府梅花鹿产业主管部门", "本行政区域内梅花鹿产业发展工作"⟩
theorem rule_4376fc22870e_6 (x : Record) :
    assess check_4376fc22870e_6 x = .missing ↔
      x.inScope check_4376fc22870e_6.office check_4376fc22870e_6.matter = .yes ∧
      allocation check_4376fc22870e_6 x = .yes ∧ x.performed check_4376fc22870e_6.office check_4376fc22870e_6.matter = .no :=
  missing_iff _ _
example : tests check_4376fc22870e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文节选
第五条（节选）　城乡规划主管部门负责电动车停放场所和充电设施建设的规划管理工作。
直接负责事项
-/
def check_cf05b6d92fd0_5 : Rule := ⟨.direct, "城乡规划主管部门", "电动车停放场所和充电设施建设的规划管理工作"⟩
theorem rule_cf05b6d92fd0_5 (x : Record) :
    assess check_cf05b6d92fd0_5 x = .missing ↔
      x.inScope check_cf05b6d92fd0_5.office check_cf05b6d92fd0_5.matter = .yes ∧
      allocation check_cf05b6d92fd0_5 x = .yes ∧ x.performed check_cf05b6d92fd0_5.office check_cf05b6d92fd0_5.matter = .no :=
  missing_iff _ _
example : tests check_cf05b6d92fd0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
