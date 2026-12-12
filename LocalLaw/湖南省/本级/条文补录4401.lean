import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二十四条（节选）　本规定所称大件商品、耐用消费品的范围，由省人民政府技术监督行政管理部门会同有关行政管理部门确定并公告。
会同分工核对
-/
def check_4ca434741c2d_24 : Rule := ⟨"本规定所称大件商品、耐用消费品的范围，", "省人民政府技术监督行政管理部门", .assignment, .joint, "有关行政管理部门", "确定并公告"⟩
theorem rule_4ca434741c2d_24 (e : Evidence) :
    review check_4ca434741c2d_24 e = outcome .assignment (e check_4ca434741c2d_24).performed ∧
      outcome .assignment (e check_4ca434741c2d_24).performed ≠ .pending ↔
    corresponds check_4ca434741c2d_24 e ∧ outcome .assignment (e check_4ca434741c2d_24).performed ≠ .pending :=
  review_iff check_4ca434741c2d_24 e
example : tests check_4ca434741c2d_24 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第七条（节选）　市容环境卫生，园林绿化，地下管线、城市照明、给排水、供气、污水处理、城市道路桥梁、加油加气充电设施、公共厕所和公共停车场等市政公用设施专项规划由设区的市、自治州、县（市）人民政府规划部门会同相关部门依法编制，报同级人民政府审批后组织实施。
会同分工核对
-/
def check_c80f74b9c063_7 : Rule := ⟨"市容环境卫生，园林绿化，地下管线、城市照明、给排水、供气、污水处理、城市道路桥梁、加油加气充电设施、公共厕所和公共停车场等市政公用设施专项规划", "设区的市、自治州、县（市）人民政府规划部门", .assignment, .joint, "相关部门", "依法编制，报同级人民政府审批后组织实施"⟩
theorem rule_c80f74b9c063_7 (e : Evidence) :
    review check_c80f74b9c063_7 e = outcome .assignment (e check_c80f74b9c063_7).performed ∧
      outcome .assignment (e check_c80f74b9c063_7).performed ≠ .pending ↔
    corresponds check_c80f74b9c063_7 e ∧ outcome .assignment (e check_c80f74b9c063_7).performed ≠ .pending :=
  review_iff check_c80f74b9c063_7 e
example : tests check_c80f74b9c063_7 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十七条（节选）　省人民政府工业和信息化行政主管部门应当会同有关行政主管部门，制定并向社会公布清洁生产企业标识具体管理办法。
会同办理义务核对
-/
def check_60933b87521f_27 : Rule := ⟨"", "省人民政府工业和信息化行政主管部门", .duty, .joint, "有关行政主管部门", "制定并向社会公布清洁生产企业标识具体管理办法"⟩
theorem rule_60933b87521f_27 (e : Evidence) :
    review check_60933b87521f_27 e = outcome .duty (e check_60933b87521f_27).performed ∧
      outcome .duty (e check_60933b87521f_27).performed ≠ .pending ↔
    corresponds check_60933b87521f_27 e ∧ outcome .duty (e check_60933b87521f_27).performed ≠ .pending :=
  review_iff check_60933b87521f_27 e
example : tests check_60933b87521f_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十三条（节选）　湘江流域水量分配方案由省人民政府水行政主管部门会同湘江流域设区的市人民政府编制，经省人民政府批准后实施。
会同分工核对
-/
def check_e44140fc931c_13 : Rule := ⟨"湘江流域水量分配方案", "省人民政府水行政主管部门", .assignment, .joint, "湘江流域设区的市人民政府", "编制，经省人民政府批准后实施"⟩
theorem rule_e44140fc931c_13 (e : Evidence) :
    review check_e44140fc931c_13 e = outcome .assignment (e check_e44140fc931c_13).performed ∧
      outcome .assignment (e check_e44140fc931c_13).performed ≠ .pending ↔
    corresponds check_e44140fc931c_13 e ∧ outcome .assignment (e check_e44140fc931c_13).performed ≠ .pending :=
  review_iff check_e44140fc931c_13 e
example : tests check_e44140fc931c_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十五条（节选）　省人民政府知识产权主管部门应当会同商务部门，制定电子商务知识产权保护指引，引导和督促电子商务平台经营者履行知识产权保护义务。
会同办理义务核对
-/
def check_e35dfb48d30c_35 : Rule := ⟨"", "省人民政府知识产权主管部门", .duty, .joint, "商务部门", "制定电子商务知识产权保护指引，引导和督促电子商务平台经营者履行知识产权保护义务"⟩
theorem rule_e35dfb48d30c_35 (e : Evidence) :
    review check_e35dfb48d30c_35 e = outcome .duty (e check_e35dfb48d30c_35).performed ∧
      outcome .duty (e check_e35dfb48d30c_35).performed ≠ .pending ↔
    corresponds check_e35dfb48d30c_35 e ∧ outcome .duty (e check_e35dfb48d30c_35).performed ≠ .pending :=
  review_iff check_e35dfb48d30c_35 e
example : tests check_e35dfb48d30c_35 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第六条（节选）　绿心保护项目库和指导性清单由省人民政府发展改革主管部门会同长沙市、株洲市、湘潭市人民政府编制，报省人民政府审批后发布。
会同分工核对
-/
def check_a82c2c0dc2e1_6 : Rule := ⟨"绿心保护项目库和指导性清单", "省人民政府发展改革主管部门", .assignment, .joint, "长沙市、株洲市、湘潭市人民政府", "编制，报省人民政府审批后发布"⟩
theorem rule_a82c2c0dc2e1_6 (e : Evidence) :
    review check_a82c2c0dc2e1_6 e = outcome .assignment (e check_a82c2c0dc2e1_6).performed ∧
      outcome .assignment (e check_a82c2c0dc2e1_6).performed ≠ .pending ↔
    corresponds check_a82c2c0dc2e1_6 e ∧ outcome .assignment (e check_a82c2c0dc2e1_6).performed ≠ .pending :=
  review_iff check_a82c2c0dc2e1_6 e
example : tests check_a82c2c0dc2e1_6 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十三条（节选）　高新技术自主创新产品由省人民政府科学技术行政部门会同有关部门，按照公开、公正的原则，依程序进行认定，并向社会公告。
会同分工核对
-/
def check_416b856e0530_23 : Rule := ⟨"高新技术自主创新产品", "省人民政府科学技术行政部门", .assignment, .joint, "有关部门", "按照公开、公正的原则，依程序进行认定，并向社会公告"⟩
theorem rule_416b856e0530_23 (e : Evidence) :
    review check_416b856e0530_23 e = outcome .assignment (e check_416b856e0530_23).performed ∧
      outcome .assignment (e check_416b856e0530_23).performed ≠ .pending ↔
    corresponds check_416b856e0530_23 e ∧ outcome .assignment (e check_416b856e0530_23).performed ≠ .pending :=
  review_iff check_416b856e0530_23 e
example : tests check_416b856e0530_23 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
