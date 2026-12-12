import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第五条（节选）　有关部门按照各自职责对不作为、乱作为等损害营商环境的行为予以依法查处。
职责分工事项
-/
def check_7cdc6358b6c6_5 : Rule := ⟨.allocated, "有关部门", "对不作为、乱作为等损害营商环境的行为予以依法查处"⟩
theorem rule_7cdc6358b6c6_5 (x : Record) :
    assess check_7cdc6358b6c6_5 x = .missing ↔
      x.inScope check_7cdc6358b6c6_5.office check_7cdc6358b6c6_5.matter = .yes ∧
      allocation check_7cdc6358b6c6_5 x = .yes ∧ x.performed check_7cdc6358b6c6_5.office check_7cdc6358b6c6_5.matter = .no :=
  missing_iff _ _
example : tests check_7cdc6358b6c6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第四条（节选）　安庆经济技术开发区、安庆高新技术产业开发区管理委员会应当在各自职责范围内依法做好住宅小区物业管理相关工作。
职责分工事项
-/
def check_469875f9e9c1_4 : Rule := ⟨.allocated, "安庆经济技术开发区、安庆高新技术产业开发区管理委员会", "依法做好住宅小区物业管理相关工作"⟩
theorem rule_469875f9e9c1_4 (x : Record) :
    assess check_469875f9e9c1_4 x = .missing ↔
      x.inScope check_469875f9e9c1_4.office check_469875f9e9c1_4.matter = .yes ∧
      allocation check_469875f9e9c1_4 x = .yes ∧ x.performed check_469875f9e9c1_4.office check_469875f9e9c1_4.matter = .no :=
  missing_iff _ _
example : tests check_469875f9e9c1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第八条（节选）　安庆经济技术开发区、安庆高新技术产业开发区管理委员会应当在各自职责范围内依法做好危险化学品安全管理相关工作。
职责分工事项
-/
def check_e048c72abd64_8 : Rule := ⟨.allocated, "安庆经济技术开发区、安庆高新技术产业开发区管理委员会", "依法做好危险化学品安全管理相关工作"⟩
theorem rule_e048c72abd64_8 (x : Record) :
    assess check_e048c72abd64_8 x = .missing ↔
      x.inScope check_e048c72abd64_8.office check_e048c72abd64_8.matter = .yes ∧
      allocation check_e048c72abd64_8 x = .yes ∧ x.performed check_e048c72abd64_8.office check_e048c72abd64_8.matter = .no :=
  missing_iff _ _
example : tests check_e048c72abd64_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第二十六条（节选）　应急管理、公安、市场监督管理、生态环境等部门按照各自职责，对危险化学品集中交易市场的建设和运营进行监督管理。
职责分工事项
-/
def check_e048c72abd64_26 : Rule := ⟨.allocated, "应急管理、公安、市场监督管理、生态环境等部门", "对危险化学品集中交易市场的建设和运营进行监督管理"⟩
theorem rule_e048c72abd64_26 (x : Record) :
    assess check_e048c72abd64_26 x = .missing ↔
      x.inScope check_e048c72abd64_26.office check_e048c72abd64_26.matter = .yes ∧
      allocation check_e048c72abd64_26 x = .yes ∧ x.performed check_e048c72abd64_26.office check_e048c72abd64_26.matter = .no :=
  missing_iff _ _
example : tests check_e048c72abd64_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第六条（节选）　安庆市人民政府、潜山县人民政府有关部门应当按照各自职责做好风景名胜区保护、管理和监督工作。
职责分工事项
-/
def check_1477b432ceba_6 : Rule := ⟨.allocated, "安庆市人民政府、潜山县人民政府有关部门", "做好风景名胜区保护、管理和监督工作"⟩
theorem rule_1477b432ceba_6 (x : Record) :
    assess check_1477b432ceba_6 x = .missing ↔
      x.inScope check_1477b432ceba_6.office check_1477b432ceba_6.matter = .yes ∧
      allocation check_1477b432ceba_6 x = .yes ∧ x.performed check_1477b432ceba_6.office check_1477b432ceba_6.matter = .no :=
  missing_iff _ _
example : tests check_1477b432ceba_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第十六条（节选）　商务、市场监管、邮政管理等部门应当按照各自职责加强监督管理。
职责分工事项
-/
def check_2460bbe74fb5_16 : Rule := ⟨.allocated, "商务、市场监管、邮政管理等部门", "加强监督管理"⟩
theorem rule_2460bbe74fb5_16 (x : Record) :
    assess check_2460bbe74fb5_16 x = .missing ↔
      x.inScope check_2460bbe74fb5_16.office check_2460bbe74fb5_16.matter = .yes ∧
      allocation check_2460bbe74fb5_16 x = .yes ∧ x.performed check_2460bbe74fb5_16.office check_2460bbe74fb5_16.matter = .no :=
  missing_iff _ _
example : tests check_2460bbe74fb5_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第四条（节选）　交通运输部门负责监督指导机动车排放性能维护（维修）、岸电管理等相关工作。
直接负责事项
-/
def check_610e69c3c7a6_4 : Rule := ⟨.direct, "交通运输部门", "监督指导机动车排放性能维护（维修）、岸电管理等相关工作"⟩
theorem rule_610e69c3c7a6_4 (x : Record) :
    assess check_610e69c3c7a6_4 x = .missing ↔
      x.inScope check_610e69c3c7a6_4.office check_610e69c3c7a6_4.matter = .yes ∧
      allocation check_610e69c3c7a6_4 x = .yes ∧ x.performed check_610e69c3c7a6_4.office check_610e69c3c7a6_4.matter = .no :=
  missing_iff _ _
example : tests check_610e69c3c7a6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文节选
第五条（节选）　公安部门负责烟花爆竹的公共安全管理。
直接负责事项
-/
def check_07686a825c98_5 : Rule := ⟨.direct, "公安部门", "烟花爆竹的公共安全管理"⟩
theorem rule_07686a825c98_5 (x : Record) :
    assess check_07686a825c98_5 x = .missing ↔
      x.inScope check_07686a825c98_5.office check_07686a825c98_5.matter = .yes ∧
      allocation check_07686a825c98_5 x = .yes ∧ x.performed check_07686a825c98_5.office check_07686a825c98_5.matter = .no :=
  missing_iff _ _
example : tests check_07686a825c98_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第六条（节选）　安庆市人民政府、太湖县人民政府相关部门应当按照各自职责做好风景区保护、管理和监督的有关工作。
职责分工事项
-/
def check_d08131d3167d_6 : Rule := ⟨.allocated, "安庆市人民政府、太湖县人民政府相关部门", "做好风景区保护、管理和监督的有关工作"⟩
theorem rule_d08131d3167d_6 (x : Record) :
    assess check_d08131d3167d_6 x = .missing ↔
      x.inScope check_d08131d3167d_6.office check_d08131d3167d_6.matter = .yes ∧
      allocation check_d08131d3167d_6 x = .yes ∧ x.performed check_d08131d3167d_6.office check_d08131d3167d_6.matter = .no :=
  missing_iff _ _
example : tests check_d08131d3167d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第四条（节选）　市人民政府相关部门按照各自职责，负责风景区的有关监督管理工作。
职责分工事项
-/
def check_fd76dc0af5b4_4 : Rule := ⟨.allocated, "市人民政府相关部门", "负责风景区的有关监督管理工作"⟩
theorem rule_fd76dc0af5b4_4 (x : Record) :
    assess check_fd76dc0af5b4_4 x = .missing ↔
      x.inScope check_fd76dc0af5b4_4.office check_fd76dc0af5b4_4.matter = .yes ∧
      allocation check_fd76dc0af5b4_4 x = .yes ∧ x.performed check_fd76dc0af5b4_4.office check_fd76dc0af5b4_4.matter = .no :=
  missing_iff _ _
example : tests check_fd76dc0af5b4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第五条（节选）　市、县（市）区人民政府自然资源和规划、住房城乡建设、生态环境、水利、交通运输、林业、市场监管、公安、应急、城市管理等部门按照各自职责，共同做好长江江豚保护管理相关工作。
职责分工事项
-/
def check_e3b24f71ce2e_5 : Rule := ⟨.allocated, "市、县（市）区人民政府自然资源和规划、住房城乡建设、生态环境、水利、交通运输、林业、市场监管、公安、应急、城市管理等部门", "共同做好长江江豚保护管理相关工作"⟩
theorem rule_e3b24f71ce2e_5 (x : Record) :
    assess check_e3b24f71ce2e_5 x = .missing ↔
      x.inScope check_e3b24f71ce2e_5.office check_e3b24f71ce2e_5.matter = .yes ∧
      allocation check_e3b24f71ce2e_5 x = .yes ∧ x.performed check_e3b24f71ce2e_5.office check_e3b24f71ce2e_5.matter = .no :=
  missing_iff _ _
example : tests check_e3b24f71ce2e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第六条（节选）　市和县(市)、区人民政府文化主管部门负责本行政区域内黄梅戏保护传承工作。
直接负责事项
-/
def check_73100aae5da5_6 : Rule := ⟨.direct, "市和县(市)、区人民政府文化主管部门", "本行政区域内黄梅戏保护传承工作"⟩
theorem rule_73100aae5da5_6 (x : Record) :
    assess check_73100aae5da5_6 x = .missing ↔
      x.inScope check_73100aae5da5_6.office check_73100aae5da5_6.matter = .yes ∧
      allocation check_73100aae5da5_6 x = .yes ∧ x.performed check_73100aae5da5_6.office check_73100aae5da5_6.matter = .no :=
  missing_iff _ _
example : tests check_73100aae5da5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
