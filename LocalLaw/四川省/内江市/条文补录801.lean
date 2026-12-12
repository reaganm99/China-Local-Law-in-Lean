import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十一条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_0ce8f41ab7e1_11 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_0ce8f41ab7e1_11 (x : Record) :
    assess check_0ce8f41ab7e1_11 x = .missing ↔
      x.inScope check_0ce8f41ab7e1_11.office check_0ce8f41ab7e1_11.matter = .yes ∧
      allocation check_0ce8f41ab7e1_11 x = .yes ∧ x.performed check_0ce8f41ab7e1_11.office check_0ce8f41ab7e1_11.matter = .no :=
  missing_iff _ _
example : tests check_0ce8f41ab7e1_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第四条（节选）　市场监督管理部门负责农贸市场管理的综合协调、考核评价等工作；
直接负责事项
-/
def check_28c996611771_4 : Rule := ⟨.direct, "市场监督管理部门", "农贸市场管理的综合协调、考核评价等工作"⟩
theorem rule_28c996611771_4 (x : Record) :
    assess check_28c996611771_4 x = .missing ↔
      x.inScope check_28c996611771_4.office check_28c996611771_4.matter = .yes ∧
      allocation check_28c996611771_4 x = .yes ∧ x.performed check_28c996611771_4.office check_28c996611771_4.matter = .no :=
  missing_iff _ _
example : tests check_28c996611771_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第三条（节选）　市人民政府城市园林绿化行政主管部门负责全市城市园林绿化工作。
直接负责事项
-/
def check_01d02694f337_3 : Rule := ⟨.direct, "市人民政府城市园林绿化行政主管部门", "全市城市园林绿化工作"⟩
theorem rule_01d02694f337_3 (x : Record) :
    assess check_01d02694f337_3 x = .missing ↔
      x.inScope check_01d02694f337_3.office check_01d02694f337_3.matter = .yes ∧
      allocation check_01d02694f337_3 x = .yes ∧ x.performed check_01d02694f337_3.office check_01d02694f337_3.matter = .no :=
  missing_iff _ _
example : tests check_01d02694f337_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第三条（节选）　市人民政府派出机构负责辖区内市容和环境卫生管理工作。
直接负责事项
-/
def check_3a2a65458642_3 : Rule := ⟨.direct, "市人民政府派出机构", "辖区内市容和环境卫生管理工作"⟩
theorem rule_3a2a65458642_3 (x : Record) :
    assess check_3a2a65458642_3 x = .missing ↔
      x.inScope check_3a2a65458642_3.office check_3a2a65458642_3.matter = .yes ∧
      allocation check_3a2a65458642_3 x = .yes ∧ x.performed check_3a2a65458642_3.office check_3a2a65458642_3.matter = .no :=
  missing_iff _ _
example : tests check_3a2a65458642_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第六条（节选）　发展改革、财政、自然资源规划、生态环境、水行政、城市管理、气象等主管部门在各自职责范围内做好海绵城市建设管理工作。
职责分工事项
-/
def check_d9e259300634_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源规划、生态环境、水行政、城市管理、气象等主管部门", "做好海绵城市建设管理工作"⟩
theorem rule_d9e259300634_6 (x : Record) :
    assess check_d9e259300634_6 x = .missing ↔
      x.inScope check_d9e259300634_6.office check_d9e259300634_6.matter = .yes ∧
      allocation check_d9e259300634_6 x = .yes ∧ x.performed check_d9e259300634_6.office check_d9e259300634_6.matter = .no :=
  missing_iff _ _
example : tests check_d9e259300634_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第五条（节选）　市人民政府城市管理主管部门负责甜城湖保护的统一管理和协调。
直接负责事项
-/
def check_5df02355e17d_5 : Rule := ⟨.direct, "市人民政府城市管理主管部门", "甜城湖保护的统一管理和协调"⟩
theorem rule_5df02355e17d_5 (x : Record) :
    assess check_5df02355e17d_5 x = .missing ↔
      x.inScope check_5df02355e17d_5.office check_5df02355e17d_5.matter = .yes ∧
      allocation check_5df02355e17d_5 x = .yes ∧ x.performed check_5df02355e17d_5.office check_5df02355e17d_5.matter = .no :=
  missing_iff _ _
example : tests check_5df02355e17d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十九条（节选）　市人民政府水行政主管部门负责对甜城湖水域实行河道疏浚和调水换水；
直接负责事项
-/
def check_5df02355e17d_19 : Rule := ⟨.direct, "市人民政府水行政主管部门", "对甜城湖水域实行河道疏浚和调水换水"⟩
theorem rule_5df02355e17d_19 (x : Record) :
    assess check_5df02355e17d_19 x = .missing ↔
      x.inScope check_5df02355e17d_19.office check_5df02355e17d_19.matter = .yes ∧
      allocation check_5df02355e17d_19 x = .yes ∧ x.performed check_5df02355e17d_19.office check_5df02355e17d_19.matter = .no :=
  missing_iff _ _
example : tests check_5df02355e17d_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第五条（节选）　政府相关部门在各自职责范围内做好生活垃圾管理工作。
职责分工事项
-/
def check_d0bb90d4f38e_5 : Rule := ⟨.allocated, "政府相关部门", "做好生活垃圾管理工作"⟩
theorem rule_d0bb90d4f38e_5 (x : Record) :
    assess check_d0bb90d4f38e_5 x = .missing ↔
      x.inScope check_d0bb90d4f38e_5.office check_d0bb90d4f38e_5.matter = .yes ∧
      allocation check_d0bb90d4f38e_5 x = .yes ∧ x.performed check_d0bb90d4f38e_5.office check_d0bb90d4f38e_5.matter = .no :=
  missing_iff _ _
example : tests check_d0bb90d4f38e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第六条（节选）　市城市管理行政执法主管部门负责本市违法建设治理工作的指导、协调和重大违法建设案件的查处工作。
直接负责事项
-/
def check_ba3efecb2ba9_6 : Rule := ⟨.direct, "市城市管理行政执法主管部门", "本市违法建设治理工作的指导、协调和重大违法建设案件的查处工作"⟩
theorem rule_ba3efecb2ba9_6 (x : Record) :
    assess check_ba3efecb2ba9_6 x = .missing ↔
      x.inScope check_ba3efecb2ba9_6.office check_ba3efecb2ba9_6.matter = .yes ∧
      allocation check_ba3efecb2ba9_6 x = .yes ∧ x.performed check_ba3efecb2ba9_6.office check_ba3efecb2ba9_6.matter = .no :=
  missing_iff _ _
example : tests check_ba3efecb2ba9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
