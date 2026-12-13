import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第六条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，其他有关部门在各自的职责范围内负责与中医药管理有关的工作。
职责主体与前置条件
-/
def check_e13ee705a9d1_6 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "本行政区域内的中医药管理工作", .responsible⟩
def applies_e13ee705a9d1_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_e13ee705a9d1_6 e == .carriedOut
theorem rule_e13ee705a9d1_6 (s : String → Bool) (e : Evidence) :
    applies_e13ee705a9d1_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府中医药主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的中医药管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府中医药主管部门" "本行政区域内的中医药管理工作" = .yes := by
  unfold applies_e13ee705a9d1_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e13ee705a9d1_6 e
example : tests check_e13ee705a9d1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e13ee705a9d1_6 (fun _ => false) e = false := rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第二十三条（节选）　工资集体协商会议由双方首席代表轮流主持，首次会议由发出协商要约书一方的首席代表主持。
指定办理主体与事项
-/
def check_044effc70ce4_23 : Rule :=
  ⟨"发出协商要约书一方的首席代表", "主持", .responsible⟩
def applies_044effc70ce4_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "工资集体协商会议由双方首席代表轮流主持，首次会议" && review check_044effc70ce4_23 e == .carriedOut
theorem rule_044effc70ce4_23 (s : String → Bool) (e : Evidence) :
    applies_044effc70ce4_23 s e = true ↔ s "工资集体协商会议由双方首席代表轮流主持，首次会议" = true ∧
    e.sameCase = true ∧ e.identity "发出协商要约书一方的首席代表" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主持" = .yes ∧ e.conditions = .yes ∧ e.action "发出协商要约书一方的首席代表" "主持" = .yes := by
  unfold applies_044effc70ce4_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_044effc70ce4_23 e
example : tests check_044effc70ce4_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_044effc70ce4_23 (fun _ => false) e = false := rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十四条（节选）　因改线等原因停用的公路路段，由公路管理机构设置禁止使用标志，并依法处理。
指定办理主体与事项
-/
def check_7a7bb120f123_24 : Rule :=
  ⟨"公路管理机构", "设置禁止使用标志", .responsible⟩
def applies_7a7bb120f123_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "因改线等原因停用的公路路段" && review check_7a7bb120f123_24 e == .carriedOut
theorem rule_7a7bb120f123_24 (s : String → Bool) (e : Evidence) :
    applies_7a7bb120f123_24 s e = true ↔ s "因改线等原因停用的公路路段" = true ∧
    e.sameCase = true ∧ e.identity "公路管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设置禁止使用标志" = .yes ∧ e.conditions = .yes ∧ e.action "公路管理机构" "设置禁止使用标志" = .yes := by
  unfold applies_7a7bb120f123_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7a7bb120f123_24 e
example : tests check_7a7bb120f123_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7a7bb120f123_24 (fun _ => false) e = false := rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第六条（节选）　县级以上人民政府制定本行政区域地方志编纂的总体工作规划，并报上级人民政府负责地方志工作的机构备案。
职责主体与前置条件
-/
def check_c89f8631037f_6 : Rule :=
  ⟨"并报上级人民政府", "地方志工作的机构备案", .responsible⟩
def applies_c89f8631037f_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府制定本行政区域地方志编纂的总体工作规划" && review check_c89f8631037f_6 e == .carriedOut
theorem rule_c89f8631037f_6 (s : String → Bool) (e : Evidence) :
    applies_c89f8631037f_6 s e = true ↔ s "县级以上人民政府制定本行政区域地方志编纂的总体工作规划" = true ∧
    e.sameCase = true ∧ e.identity "并报上级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "地方志工作的机构备案" = .yes ∧ e.conditions = .yes ∧ e.action "并报上级人民政府" "地方志工作的机构备案" = .yes := by
  unfold applies_c89f8631037f_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c89f8631037f_6 e
example : tests check_c89f8631037f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c89f8631037f_6 (fun _ => false) e = false := rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十条（节选）　常务委员会会议第一次审议法规案，先由全体会议听取提案人的说明，听取有关的专门委员会关于法规草案审议意见的报告，再由分组会议进行审议。
指定办理主体与事项
-/
def check_cd18224d19e5_30 : Rule :=
  ⟨"分组会议", "进行审议", .responsible⟩
def applies_cd18224d19e5_30 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会会议第一次审议法规案，先由全体会议听取提案人的说明，听取有关的专门委员会关于法规草案审议意见的报告，再" && review check_cd18224d19e5_30 e == .carriedOut
theorem rule_cd18224d19e5_30 (s : String → Bool) (e : Evidence) :
    applies_cd18224d19e5_30 s e = true ↔ s "常务委员会会议第一次审议法规案，先由全体会议听取提案人的说明，听取有关的专门委员会关于法规草案审议意见的报告，再" = true ∧
    e.sameCase = true ∧ e.identity "分组会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "进行审议" = .yes ∧ e.conditions = .yes ∧ e.action "分组会议" "进行审议" = .yes := by
  unfold applies_cd18224d19e5_30
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_cd18224d19e5_30 e
example : tests check_cd18224d19e5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_cd18224d19e5_30 (fun _ => false) e = false := rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十四条（节选）　城市公共汽电车线路和站点设置，由城市交通运输主管部门会同公安、住房和城乡建设等部门根据城市公共汽电车客运专项规划，遵循居民出行便捷、换乘方便、布局合理的原则，经广泛征求公众意见后确定。
指定办理主体与事项
-/
def check_4f7b9d5e80c3_14 : Rule :=
  ⟨"城市交通运输主管部门", "会同公安、住房和城乡建设等部门根据城市公共汽电车客运专项规划", .responsible⟩
def applies_4f7b9d5e80c3_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "城市公共汽电车线路和站点设置" && review check_4f7b9d5e80c3_14 e == .carriedOut
theorem rule_4f7b9d5e80c3_14 (s : String → Bool) (e : Evidence) :
    applies_4f7b9d5e80c3_14 s e = true ↔ s "城市公共汽电车线路和站点设置" = true ∧
    e.sameCase = true ∧ e.identity "城市交通运输主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同公安、住房和城乡建设等部门根据城市公共汽电车客运专项规划" = .yes ∧ e.conditions = .yes ∧ e.action "城市交通运输主管部门" "会同公安、住房和城乡建设等部门根据城市公共汽电车客运专项规划" = .yes := by
  unfold applies_4f7b9d5e80c3_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4f7b9d5e80c3_14 e
example : tests check_4f7b9d5e80c3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4f7b9d5e80c3_14 (fun _ => false) e = false := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十七条（节选）　常务委员会听取的专项工作报告及审议意见，人民政府、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况的报告，由人事代表选举委员会或者人事代表工作机构向本级人民代表大会代表通报，由常务委员会办事机构向社会公布。
指定办理主体与事项
-/
def check_8c311be551e7_17 : Rule :=
  ⟨"人事代表", "选举委员会或者人事代表工作机构向本级人民代表大会代表通报", .responsible⟩
def applies_8c311be551e7_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会听取的专项工作报告及审议意见，人民政府、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况的报告" && review check_8c311be551e7_17 e == .carriedOut
theorem rule_8c311be551e7_17 (s : String → Bool) (e : Evidence) :
    applies_8c311be551e7_17 s e = true ↔ s "常务委员会听取的专项工作报告及审议意见，人民政府、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况的报告" = true ∧
    e.sameCase = true ∧ e.identity "人事代表" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "选举委员会或者人事代表工作机构向本级人民代表大会代表通报" = .yes ∧ e.conditions = .yes ∧ e.action "人事代表" "选举委员会或者人事代表工作机构向本级人民代表大会代表通报" = .yes := by
  unfold applies_8c311be551e7_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8c311be551e7_17 e
example : tests check_8c311be551e7_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8c311be551e7_17 (fun _ => false) e = false := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十二条（节选）　常务委员会听取的国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告及审议意见，人民政府对审议意见研究处理情况或者执行决议情况的报告，由人事代表选举委员会或者人事代表工作机构向本级人民代表大会代表通报，由常务委员会办事机构向社会公布。
指定办理主体与事项
-/
def check_8c311be551e7_32 : Rule :=
  ⟨"人事代表", "选举委员会或者人事代表工作机构向本级人民代表大会代表通报", .responsible⟩
def applies_8c311be551e7_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会听取的国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告及审议意见，人民政府对审议意见研究处理情况或者执行决议情况的报告" && review check_8c311be551e7_32 e == .carriedOut
theorem rule_8c311be551e7_32 (s : String → Bool) (e : Evidence) :
    applies_8c311be551e7_32 s e = true ↔ s "常务委员会听取的国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告及审议意见，人民政府对审议意见研究处理情况或者执行决议情况的报告" = true ∧
    e.sameCase = true ∧ e.identity "人事代表" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "选举委员会或者人事代表工作机构向本级人民代表大会代表通报" = .yes ∧ e.conditions = .yes ∧ e.action "人事代表" "选举委员会或者人事代表工作机构向本级人民代表大会代表通报" = .yes := by
  unfold applies_8c311be551e7_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8c311be551e7_32 e
example : tests check_8c311be551e7_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8c311be551e7_32 (fun _ => false) e = false := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十二条（节选）　常务委员会的执法检查报告及审议意见、人民政府、人民法院或者人民检察院对审议意见研究处理情况的报告，由人事代表选举委员会或者人事代表工作机构向本级人民代表大会代表通报，由常务委员会办事机构向社会公布。
指定办理主体与事项
-/
def check_8c311be551e7_42 : Rule :=
  ⟨"人事代表", "选举委员会或者人事代表工作机构向本级人民代表大会代表通报", .responsible⟩
def applies_8c311be551e7_42 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会的执法检查报告及审议意见、人民政府、人民法院或者人民检察院对审议意见研究处理情况的报告" && review check_8c311be551e7_42 e == .carriedOut
theorem rule_8c311be551e7_42 (s : String → Bool) (e : Evidence) :
    applies_8c311be551e7_42 s e = true ↔ s "常务委员会的执法检查报告及审议意见、人民政府、人民法院或者人民检察院对审议意见研究处理情况的报告" = true ∧
    e.sameCase = true ∧ e.identity "人事代表" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "选举委员会或者人事代表工作机构向本级人民代表大会代表通报" = .yes ∧ e.conditions = .yes ∧ e.action "人事代表" "选举委员会或者人事代表工作机构向本级人民代表大会代表通报" = .yes := by
  unfold applies_8c311be551e7_42
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8c311be551e7_42 e
example : tests check_8c311be551e7_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8c311be551e7_42 (fun _ => false) e = false := rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十一条（节选）　前款所列场所的具体周边距离，由省人民政府规定。
指定办理主体与事项
-/
def check_2a25dc7ad2b1_21 : Rule :=
  ⟨"省人民政府", "规定", .responsible⟩
def applies_2a25dc7ad2b1_21 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所列场所的具体周边距离" && review check_2a25dc7ad2b1_21 e == .carriedOut
theorem rule_2a25dc7ad2b1_21 (s : String → Bool) (e : Evidence) :
    applies_2a25dc7ad2b1_21 s e = true ↔ s "前款所列场所的具体周边距离" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "规定" = .yes := by
  unfold applies_2a25dc7ad2b1_21
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2a25dc7ad2b1_21 e
example : tests check_2a25dc7ad2b1_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2a25dc7ad2b1_21 (fun _ => false) e = false := rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十三条（节选）　罚款、没收财物的票据，由省财政部门统一出式，市（地、州）财政部门监制和管理，对单位的罚款数额在三十元以下或对个人的罚款，必须使用统一规定的印有人民币面额的票据。
指定办理主体与事项
-/
def check_bc76a49b776c_13 : Rule :=
  ⟨"省财政部门", "统一出式", .responsible⟩
def applies_bc76a49b776c_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "罚款、没收财物的票据" && review check_bc76a49b776c_13 e == .carriedOut
theorem rule_bc76a49b776c_13 (s : String → Bool) (e : Evidence) :
    applies_bc76a49b776c_13 s e = true ↔ s "罚款、没收财物的票据" = true ∧
    e.sameCase = true ∧ e.identity "省财政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一出式" = .yes ∧ e.conditions = .yes ∧ e.action "省财政部门" "统一出式" = .yes := by
  unfold applies_bc76a49b776c_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bc76a49b776c_13 e
example : tests check_bc76a49b776c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bc76a49b776c_13 (fun _ => false) e = false := rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十五条（节选）　由县级林业和草原主管部门集中管理和按规定使用，市（州）林业和草原主管部门负责审核监督。
职责主体与前置条件
-/
def check_97747815740f_15 : Rule :=
  ⟨"市（州）林业和草原主管部门", "审核监督", .responsible⟩
def applies_97747815740f_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "由县级林业和草原主管部门集中管理和按规定使用" && review check_97747815740f_15 e == .carriedOut
theorem rule_97747815740f_15 (s : String → Bool) (e : Evidence) :
    applies_97747815740f_15 s e = true ↔ s "由县级林业和草原主管部门集中管理和按规定使用" = true ∧
    e.sameCase = true ∧ e.identity "市（州）林业和草原主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "审核监督" = .yes ∧ e.conditions = .yes ∧ e.action "市（州）林业和草原主管部门" "审核监督" = .yes := by
  unfold applies_97747815740f_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_97747815740f_15 e
example : tests check_97747815740f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_97747815740f_15 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
