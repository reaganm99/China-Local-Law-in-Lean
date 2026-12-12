import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第六条（节选）　市、县（市、区）绿化委员会负责组织协调、督促指导本行政区域内古树名木保护管理工作。
直接负责事项
-/
def check_a498fa4a2b5b_6 : Rule := ⟨.direct, "市、县（市、区）绿化委员会", "组织协调、督促指导本行政区域内古树名木保护管理工作"⟩
theorem rule_a498fa4a2b5b_6 (x : Record) :
    assess check_a498fa4a2b5b_6 x = .missing ↔
      x.inScope check_a498fa4a2b5b_6.office check_a498fa4a2b5b_6.matter = .yes ∧
      allocation check_a498fa4a2b5b_6 x = .yes ∧ x.performed check_a498fa4a2b5b_6.office check_a498fa4a2b5b_6.matter = .no :=
  missing_iff _ _
example : tests check_a498fa4a2b5b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十八条（节选）　市人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_3b295c1678ae_58 : Rule := ⟨.direct, "市人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_3b295c1678ae_58 (x : Record) :
    assess check_3b295c1678ae_58 x = .missing ↔
      x.inScope check_3b295c1678ae_58.office check_3b295c1678ae_58.matter = .yes ∧
      allocation check_3b295c1678ae_58 x = .yes ∧ x.performed check_3b295c1678ae_58.office check_3b295c1678ae_58.matter = .no :=
  missing_iff _ _
example : tests check_3b295c1678ae_58 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第六条（节选）　市、县（市、区）人民政府其他相关部门在各自职责范围内对扬尘污染防治工作实施监督管理。
职责分工事项
-/
def check_73e2ce57868f_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他相关部门", "对扬尘污染防治工作实施监督管理"⟩
theorem rule_73e2ce57868f_6 (x : Record) :
    assess check_73e2ce57868f_6 x = .missing ↔
      x.inScope check_73e2ce57868f_6.office check_73e2ce57868f_6.matter = .yes ∧
      allocation check_73e2ce57868f_6 x = .yes ∧ x.performed check_73e2ce57868f_6.office check_73e2ce57868f_6.matter = .no :=
  missing_iff _ _
example : tests check_73e2ce57868f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第九条（节选）　住房和城乡建设、交通运输、水务、自然资源等主管部门负责建筑、市政、城市绿化、道路建设、水利等建设工程扬尘污染防治监督管理。
直接负责事项
-/
def check_73e2ce57868f_9 : Rule := ⟨.direct, "住房和城乡建设、交通运输、水务、自然资源等主管部门", "建筑、市政、城市绿化、道路建设、水利等建设工程扬尘污染防治监督管理"⟩
theorem rule_73e2ce57868f_9 (x : Record) :
    assess check_73e2ce57868f_9 x = .missing ↔
      x.inScope check_73e2ce57868f_9.office check_73e2ce57868f_9.matter = .yes ∧
      allocation check_73e2ce57868f_9 x = .yes ∧ x.performed check_73e2ce57868f_9.office check_73e2ce57868f_9.matter = .no :=
  missing_iff _ _
example : tests check_73e2ce57868f_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第十三条（节选）　自然资源、能源等主管部门负责矿产资源开发、矿山环境治理项目扬尘污染防治监督管理。
直接负责事项
-/
def check_73e2ce57868f_13 : Rule := ⟨.direct, "自然资源、能源等主管部门", "矿产资源开发、矿山环境治理项目扬尘污染防治监督管理"⟩
theorem rule_73e2ce57868f_13 (x : Record) :
    assess check_73e2ce57868f_13 x = .missing ↔
      x.inScope check_73e2ce57868f_13.office check_73e2ce57868f_13.matter = .yes ∧
      allocation check_73e2ce57868f_13 x = .yes ∧ x.performed check_73e2ce57868f_13.office check_73e2ce57868f_13.matter = .no :=
  missing_iff _ _
example : tests check_73e2ce57868f_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第十六条（节选）　交通运输等主管部门负责机动车道路运输、道路绿化、道路清扫保洁等产生扬尘污染防治监督管理。
直接负责事项
-/
def check_73e2ce57868f_16 : Rule := ⟨.direct, "交通运输等主管部门", "机动车道路运输、道路绿化、道路清扫保洁等产生扬尘污染防治监督管理"⟩
theorem rule_73e2ce57868f_16 (x : Record) :
    assess check_73e2ce57868f_16 x = .missing ↔
      x.inScope check_73e2ce57868f_16.office check_73e2ce57868f_16.matter = .yes ∧
      allocation check_73e2ce57868f_16 x = .yes ∧ x.performed check_73e2ce57868f_16.office check_73e2ce57868f_16.matter = .no :=
  missing_iff _ _
example : tests check_73e2ce57868f_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第十九条（节选）　生态环境主管部门负责物料堆场、露天仓储等场所扬尘污染防治监督管理。
直接负责事项
-/
def check_73e2ce57868f_19 : Rule := ⟨.direct, "生态环境主管部门", "物料堆场、露天仓储等场所扬尘污染防治监督管理"⟩
theorem rule_73e2ce57868f_19 (x : Record) :
    assess check_73e2ce57868f_19 x = .missing ↔
      x.inScope check_73e2ce57868f_19.office check_73e2ce57868f_19.matter = .yes ∧
      allocation check_73e2ce57868f_19 x = .yes ∧ x.performed check_73e2ce57868f_19.office check_73e2ce57868f_19.matter = .no :=
  missing_iff _ _
example : tests check_73e2ce57868f_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第二十一条（节选）　城市绿化和市容环境卫生主管部门负责城市绿化工程、绿地养护和城市道路清扫保洁扬尘污染防治监督管理。
直接负责事项
-/
def check_73e2ce57868f_21 : Rule := ⟨.direct, "城市绿化和市容环境卫生主管部门", "城市绿化工程、绿地养护和城市道路清扫保洁扬尘污染防治监督管理"⟩
theorem rule_73e2ce57868f_21 (x : Record) :
    assess check_73e2ce57868f_21 x = .missing ↔
      x.inScope check_73e2ce57868f_21.office check_73e2ce57868f_21.matter = .yes ∧
      allocation check_73e2ce57868f_21 x = .yes ∧ x.performed check_73e2ce57868f_21.office check_73e2ce57868f_21.matter = .no :=
  missing_iff _ _
example : tests check_73e2ce57868f_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第五条（节选）　自然资源部门负责建设项目停车泊位配建指标的核定、调整以及停车设施项目规划审批和监督等工作。
直接负责事项
-/
def check_32af51031136_5 : Rule := ⟨.direct, "自然资源部门", "建设项目停车泊位配建指标的核定、调整以及停车设施项目规划审批和监督等工作"⟩
theorem rule_32af51031136_5 (x : Record) :
    assess check_32af51031136_5 x = .missing ↔
      x.inScope check_32af51031136_5.office check_32af51031136_5.matter = .yes ∧
      allocation check_32af51031136_5 x = .yes ∧ x.performed check_32af51031136_5.office check_32af51031136_5.matter = .no :=
  missing_iff _ _
example : tests check_32af51031136_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第五条（节选）　城市管理执法部门负责限制燃放区域以内的其他烟花爆竹燃放的管理。
直接负责事项
-/
def check_aa4beb8c4c6f_5 : Rule := ⟨.direct, "城市管理执法部门", "限制燃放区域以内的其他烟花爆竹燃放的管理"⟩
theorem rule_aa4beb8c4c6f_5 (x : Record) :
    assess check_aa4beb8c4c6f_5 x = .missing ↔
      x.inScope check_aa4beb8c4c6f_5.office check_aa4beb8c4c6f_5.matter = .yes ∧
      allocation check_aa4beb8c4c6f_5 x = .yes ∧ x.performed check_aa4beb8c4c6f_5.office check_aa4beb8c4c6f_5.matter = .no :=
  missing_iff _ _
example : tests check_aa4beb8c4c6f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第六条（节选）　市人民政府生态环境主管部门及其派出机构负责对本行政区域内饮用水水源地保护实施统一监督管理。
直接负责事项
-/
def check_a55d12502045_6 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "对本行政区域内饮用水水源地保护实施统一监督管理"⟩
theorem rule_a55d12502045_6 (x : Record) :
    assess check_a55d12502045_6 x = .missing ↔
      x.inScope check_a55d12502045_6.office check_a55d12502045_6.matter = .yes ∧
      allocation check_a55d12502045_6 x = .yes ∧ x.performed check_a55d12502045_6.office check_a55d12502045_6.matter = .no :=
  missing_iff _ _
example : tests check_a55d12502045_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
