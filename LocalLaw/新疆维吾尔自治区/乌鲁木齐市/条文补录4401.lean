import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第六十条（节选）　常务委员会法制工作机构可以会同有关工作机构对有关本市地方性法规具体问题的询问进行研究，予以答复，并报常务委员会备案。
会同办理许可核对
-/
def check_4fb05441b184_60 : Rule := ⟨"", "常务委员会法制工作机构", .option, .joint, "有关工作机构", "对有关本市地方性法规具体问题的询问进行研究，予以答复，并报常务委员会备案"⟩
theorem rule_4fb05441b184_60 (e : Evidence) :
    review check_4fb05441b184_60 e = outcome .option (e check_4fb05441b184_60).performed ∧
      outcome .option (e check_4fb05441b184_60).performed ≠ .pending ↔
    corresponds check_4fb05441b184_60 e ∧ outcome .option (e check_4fb05441b184_60).performed ≠ .pending :=
  review_iff check_4fb05441b184_60 e
example : tests check_4fb05441b184_60 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第十一条（节选）　专项规划由相关部门会同市城乡规划主管部门组织编制，报市人民政府审批。
会同分工核对
-/
def check_4c38efe96492_11 : Rule := ⟨"专项规划", "相关部门", .assignment, .joint, "市城乡规划主管部门", "组织编制，报市人民政府审批"⟩
theorem rule_4c38efe96492_11 (e : Evidence) :
    review check_4c38efe96492_11 e = outcome .assignment (e check_4c38efe96492_11).performed ∧
      outcome .assignment (e check_4c38efe96492_11).performed ≠ .pending ↔
    corresponds check_4c38efe96492_11 e ∧ outcome .assignment (e check_4c38efe96492_11).performed ≠ .pending :=
  review_iff check_4c38efe96492_11 e
example : tests check_4c38efe96492_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四十一条（节选）　逾期未改造或者未拆除的，由市市容环境卫生行政管理部门会同城市规划管理部门组织强制拆除。
会同分工核对
-/
def check_c566d4a0ec6d_41 : Rule := ⟨"逾期未改造或者未拆除的，", "市市容环境卫生行政管理部门", .assignment, .joint, "城市规划管理部门", "组织强制拆除"⟩
theorem rule_c566d4a0ec6d_41 (e : Evidence) :
    review check_c566d4a0ec6d_41 e = outcome .assignment (e check_c566d4a0ec6d_41).performed ∧
      outcome .assignment (e check_c566d4a0ec6d_41).performed ≠ .pending ↔
    corresponds check_c566d4a0ec6d_41 e ∧ outcome .assignment (e check_c566d4a0ec6d_41).performed ≠ .pending :=
  review_iff check_c566d4a0ec6d_41 e
example : tests check_c566d4a0ec6d_41 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第四十一条（节选）　城市热力价格的制定和调整由市价格行政主管部门会同市城市热力行政主管部门提出方案，并举行听证会，依法按程序报批后实施。
会同分工核对
-/
def check_b5316fb27c78_41 : Rule := ⟨"城市热力价格的制定和调整", "市价格行政主管部门", .assignment, .joint, "市城市热力行政主管部门", "提出方案，并举行听证会，依法按程序报批后实施"⟩
theorem rule_b5316fb27c78_41 (e : Evidence) :
    review check_b5316fb27c78_41 e = outcome .assignment (e check_b5316fb27c78_41).performed ∧
      outcome .assignment (e check_b5316fb27c78_41).performed ≠ .pending ↔
    corresponds check_b5316fb27c78_41 e ∧ outcome .assignment (e check_b5316fb27c78_41).performed ≠ .pending :=
  review_iff check_b5316fb27c78_41 e
example : tests check_b5316fb27c78_41 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第二十七条（节选）　环境保护行政主管部门可以会同相关部门对非道路移动机械排气污染状况等进行现场抽查，非道路移动机械所有人或使用人应予配合。
会同办理许可核对
-/
def check_bb0aee8de5a2_27 : Rule := ⟨"", "环境保护行政主管部门", .option, .joint, "相关部门", "对非道路移动机械排气污染状况等进行现场抽查，非道路移动机械所有人或使用人应予配合"⟩
theorem rule_bb0aee8de5a2_27 (e : Evidence) :
    review check_bb0aee8de5a2_27 e = outcome .option (e check_bb0aee8de5a2_27).performed ∧
      outcome .option (e check_bb0aee8de5a2_27).performed ≠ .pending ↔
    corresponds check_bb0aee8de5a2_27 e ∧ outcome .option (e check_bb0aee8de5a2_27).performed ≠ .pending :=
  review_iff check_bb0aee8de5a2_27 e
example : tests check_bb0aee8de5a2_27 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十条（节选）　实行政府指导价的物业服务收费，由市价格行政管理部门会同市房产行政管理部门根据住宅物业种类、服务内容、服务等级和物价指数变动情况，制定相应的基准价和浮动幅度，并向社会公布。
会同分工核对
-/
def check_5a700e25ed78_50 : Rule := ⟨"实行政府指导价的物业服务收费，", "市价格行政管理部门", .assignment, .joint, "市房产行政管理部门", "根据住宅物业种类、服务内容、服务等级和物价指数变动情况，制定相应的基准价和浮动幅度，并向社会公布"⟩
theorem rule_5a700e25ed78_50 (e : Evidence) :
    review check_5a700e25ed78_50 e = outcome .assignment (e check_5a700e25ed78_50).performed ∧
      outcome .assignment (e check_5a700e25ed78_50).performed ≠ .pending ↔
    corresponds check_5a700e25ed78_50 e ∧ outcome .assignment (e check_5a700e25ed78_50).performed ≠ .pending :=
  review_iff check_5a700e25ed78_50 e
example : tests check_5a700e25ed78_50 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
