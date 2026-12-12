import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十九条（节选）　市中小企业发展促进部门应当会同有关部门，引导中小企业实施股份制改造，对中小企业进行上市辅导，提供相关政策支持和配套服务。
会同办理义务核对
-/
def check_fd08311c2ccb_19 : Rule := ⟨"", "市中小企业发展促进部门", .duty, .joint, "有关部门", "引导中小企业实施股份制改造，对中小企业进行上市辅导，提供相关政策支持和配套服务"⟩
theorem rule_fd08311c2ccb_19 (e : Evidence) :
    review check_fd08311c2ccb_19 e = outcome .duty (e check_fd08311c2ccb_19).performed ∧
      outcome .duty (e check_fd08311c2ccb_19).performed ≠ .pending ↔
    corresponds check_fd08311c2ccb_19 e ∧ outcome .duty (e check_fd08311c2ccb_19).performed ≠ .pending :=
  review_iff check_fd08311c2ccb_19 e
example : tests check_fd08311c2ccb_19 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十三条（节选）　市人民政府确定需要编制分区规划的，由市城乡规划主管部门会同有关区人民政府组织编制，报市人民政府审批。
会同分工核对
-/
def check_c2f1437f4504_23 : Rule := ⟨"市人民政府确定需要编制分区规划的，", "市城乡规划主管部门", .assignment, .joint, "有关区人民政府", "组织编制，报市人民政府审批"⟩
theorem rule_c2f1437f4504_23 (e : Evidence) :
    review check_c2f1437f4504_23 e = outcome .assignment (e check_c2f1437f4504_23).performed ∧
      outcome .assignment (e check_c2f1437f4504_23).performed ≠ .pending ↔
    corresponds check_c2f1437f4504_23 e ∧ outcome .assignment (e check_c2f1437f4504_23).performed ≠ .pending :=
  review_iff check_c2f1437f4504_23 e
example : tests check_c2f1437f4504_23 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第八条（节选）　市住房城乡建设部门应当会同有关部门，根据国家有关规定制定本市城市体检工作方案。
会同办理义务核对
-/
def check_b8083ba54a43_8 : Rule := ⟨"", "市住房城乡建设部门", .duty, .joint, "有关部门", "根据国家有关规定制定本市城市体检工作方案"⟩
theorem rule_b8083ba54a43_8 (e : Evidence) :
    review check_b8083ba54a43_8 e = outcome .duty (e check_b8083ba54a43_8).performed ∧
      outcome .duty (e check_b8083ba54a43_8).performed ≠ .pending ↔
    corresponds check_b8083ba54a43_8 e ∧ outcome .duty (e check_b8083ba54a43_8).performed ≠ .pending :=
  review_iff check_b8083ba54a43_8 e
example : tests check_b8083ba54a43_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十二条（节选）　基本农田保护区的划区定界工作，以乡、镇为单位进行，由区、县人民政府土地行政主管部门会同农业行政主管部门组织实施。
会同分工核对
-/
def check_b05ff8383ac8_12 : Rule := ⟨"基本农田保护区的划区定界工作，以乡、镇为单位进行，", "区、县人民政府土地行政主管部门", .assignment, .joint, "农业行政主管部门", "组织实施"⟩
theorem rule_b05ff8383ac8_12 (e : Evidence) :
    review check_b05ff8383ac8_12 e = outcome .assignment (e check_b05ff8383ac8_12).performed ∧
      outcome .assignment (e check_b05ff8383ac8_12).performed ≠ .pending ↔
    corresponds check_b05ff8383ac8_12 e ∧ outcome .assignment (e check_b05ff8383ac8_12).performed ≠ .pending :=
  review_iff check_b05ff8383ac8_12 e
example : tests check_b05ff8383ac8_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十三条（节选）　市工业和信息化行政主管部门应当会同有关部门，严格执行国家有关淘汰落后产品、工艺、设备的规定。
会同办理义务核对
-/
def check_9a0d228dba15_13 : Rule := ⟨"", "市工业和信息化行政主管部门", .duty, .joint, "有关部门", "严格执行国家有关淘汰落后产品、工艺、设备的规定"⟩
theorem rule_9a0d228dba15_13 (e : Evidence) :
    review check_9a0d228dba15_13 e = outcome .duty (e check_9a0d228dba15_13).performed ∧
      outcome .duty (e check_9a0d228dba15_13).performed ≠ .pending ↔
    corresponds check_9a0d228dba15_13 e ∧ outcome .duty (e check_9a0d228dba15_13).performed ≠ .pending :=
  review_iff check_9a0d228dba15_13 e
example : tests check_9a0d228dba15_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第六条（节选）　乡、镇人民政府应当配合教育行政部门做好义务教育工作，在办学条件等方面支持义务教育发展。
配合办理义务核对
-/
def check_a5d0d9d206bc_6 : Rule := ⟨"", "乡、镇人民政府", .duty, .cooperate, "教育行政部门", "做好义务教育工作，在办学条件等方面支持义务教育发展"⟩
theorem rule_a5d0d9d206bc_6 (e : Evidence) :
    review check_a5d0d9d206bc_6 e = outcome .duty (e check_a5d0d9d206bc_6).performed ∧
      outcome .duty (e check_a5d0d9d206bc_6).performed ≠ .pending ↔
    corresponds check_a5d0d9d206bc_6 e ∧ outcome .duty (e check_a5d0d9d206bc_6).performed ≠ .pending :=
  review_iff check_a5d0d9d206bc_6 e
example : tests check_a5d0d9d206bc_6 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十条（节选）　文化和旅游部门应当会同人力资源和社会保障等部门，健全旅游相关专业人才引进机制，促进人才资源交流与共享。
会同办理义务核对
-/
def check_5945dc7423fb_40 : Rule := ⟨"", "文化和旅游部门", .duty, .joint, "人力资源和社会保障等部门", "健全旅游相关专业人才引进机制，促进人才资源交流与共享"⟩
theorem rule_5945dc7423fb_40 (e : Evidence) :
    review check_5945dc7423fb_40 e = outcome .duty (e check_5945dc7423fb_40).performed ∧
      outcome .duty (e check_5945dc7423fb_40).performed ≠ .pending ↔
    corresponds check_5945dc7423fb_40 e ∧ outcome .duty (e check_5945dc7423fb_40).performed ≠ .pending :=
  review_iff check_5945dc7423fb_40 e
example : tests check_5945dc7423fb_40 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三十二条（节选）　市标准化行政主管部门应当会同市有关行政主管部门建设标准化公共服务平台，充分运用大数据、云计算、人工智能等现代信息技术，为社会团体、企业事业单位和社会公众查询或者咨询标准信息等提供便利的公共服务。
会同办理义务核对
-/
def check_59b6e4cc1dc8_32 : Rule := ⟨"", "市标准化行政主管部门", .duty, .joint, "市有关行政主管部门", "建设标准化公共服务平台，充分运用大数据、云计算、人工智能等现代信息技术，为社会团体、企业事业单位和社会公众查询或者咨询标准信息等提供便利的公共服务"⟩
theorem rule_59b6e4cc1dc8_32 (e : Evidence) :
    review check_59b6e4cc1dc8_32 e = outcome .duty (e check_59b6e4cc1dc8_32).performed ∧
      outcome .duty (e check_59b6e4cc1dc8_32).performed ≠ .pending ↔
    corresponds check_59b6e4cc1dc8_32 e ∧ outcome .duty (e check_59b6e4cc1dc8_32).performed ≠ .pending :=
  review_iff check_59b6e4cc1dc8_32 e
example : tests check_59b6e4cc1dc8_32 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十一条（节选）　市工业和信息化行政主管部门应当会同有关部门，严格执行国家有关淘汰严重污染水环境的产品、工艺、设备的规定。
会同办理义务核对
-/
def check_6796228f520e_41 : Rule := ⟨"", "市工业和信息化行政主管部门", .duty, .joint, "有关部门", "严格执行国家有关淘汰严重污染水环境的产品、工艺、设备的规定"⟩
theorem rule_6796228f520e_41 (e : Evidence) :
    review check_6796228f520e_41 e = outcome .duty (e check_6796228f520e_41).performed ∧
      outcome .duty (e check_6796228f520e_41).performed ≠ .pending ↔
    corresponds check_6796228f520e_41 e ∧ outcome .duty (e check_6796228f520e_41).performed ≠ .pending :=
  review_iff check_6796228f520e_41 e
example : tests check_6796228f520e_41 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十一条（节选）　法律援助经济困难标准，由市司法行政部门会同市发展改革、民政、人力资源和社会保障等部门，根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素提出，报市人民政府确定后公布实施，并实行动态调整。
会同分工核对
-/
def check_8a4910fa2c92_21 : Rule := ⟨"法律援助经济困难标准，", "市司法行政部门", .assignment, .joint, "市发展改革、民政、人力资源和社会保障等部门", "根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素提出，报市人民政府确定后公布实施，并实行动态调整"⟩
theorem rule_8a4910fa2c92_21 (e : Evidence) :
    review check_8a4910fa2c92_21 e = outcome .assignment (e check_8a4910fa2c92_21).performed ∧
      outcome .assignment (e check_8a4910fa2c92_21).performed ≠ .pending ↔
    corresponds check_8a4910fa2c92_21 e ∧ outcome .assignment (e check_8a4910fa2c92_21).performed ≠ .pending :=
  review_iff check_8a4910fa2c92_21 e
example : tests check_8a4910fa2c92_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第九条（节选）　市规划资源部门应当会同有关部门，按照统筹建设、资源共享的原则，建立统一的卫星导航定位基准服务系统，提供导航定位基准信息公共服务。
会同办理义务核对
-/
def check_fdd73ddfb5d6_9 : Rule := ⟨"", "市规划资源部门", .duty, .joint, "有关部门", "按照统筹建设、资源共享的原则，建立统一的卫星导航定位基准服务系统，提供导航定位基准信息公共服务"⟩
theorem rule_fdd73ddfb5d6_9 (e : Evidence) :
    review check_fdd73ddfb5d6_9 e = outcome .duty (e check_fdd73ddfb5d6_9).performed ∧
      outcome .duty (e check_fdd73ddfb5d6_9).performed ≠ .pending ↔
    corresponds check_fdd73ddfb5d6_9 e ∧ outcome .duty (e check_fdd73ddfb5d6_9).performed ≠ .pending :=
  review_iff check_fdd73ddfb5d6_9 e
example : tests check_fdd73ddfb5d6_9 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十七条（节选）　市规划资源部门应当会同有关部门，加强对卫星导航定位基准站建设和运行维护的规范、指导和监督管理。
会同办理义务核对
-/
def check_fdd73ddfb5d6_37 : Rule := ⟨"", "市规划资源部门", .duty, .joint, "有关部门", "加强对卫星导航定位基准站建设和运行维护的规范、指导和监督管理"⟩
theorem rule_fdd73ddfb5d6_37 (e : Evidence) :
    review check_fdd73ddfb5d6_37 e = outcome .duty (e check_fdd73ddfb5d6_37).performed ∧
      outcome .duty (e check_fdd73ddfb5d6_37).performed ≠ .pending ↔
    corresponds check_fdd73ddfb5d6_37 e ∧ outcome .duty (e check_fdd73ddfb5d6_37).performed ≠ .pending :=
  review_iff check_fdd73ddfb5d6_37 e
example : tests check_fdd73ddfb5d6_37 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
