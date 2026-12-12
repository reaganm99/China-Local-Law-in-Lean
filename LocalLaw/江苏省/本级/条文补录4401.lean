import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十九条（节选）　实行告知承诺的具体事项清单，由政务服务管理部门会同有关主管部门依法确定，并向社会公布。
会同分工核对
-/
def check_7f9882335c0b_29 : Rule := ⟨"实行告知承诺的具体事项清单，", "政务服务管理部门", .assignment, .joint, "有关主管部门", "依法确定，并向社会公布"⟩
theorem rule_7f9882335c0b_29 (e : Evidence) :
    review check_7f9882335c0b_29 e = outcome .assignment (e check_7f9882335c0b_29).performed ∧
      outcome .assignment (e check_7f9882335c0b_29).performed ≠ .pending ↔
    corresponds check_7f9882335c0b_29 e ∧ outcome .assignment (e check_7f9882335c0b_29).performed ≠ .pending :=
  review_iff check_7f9882335c0b_29 e
example : tests check_7f9882335c0b_29 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第二十四条（节选）　财政部门、农村扶贫开发工作机构应当会同有关部门，对财政专项扶贫资金的使用和管理进行绩效考核评价。
会同办理义务核对
-/
def check_bd0e0ea9d2b9_24 : Rule := ⟨"", "财政部门、农村扶贫开发工作机构", .duty, .joint, "有关部门", "对财政专项扶贫资金的使用和管理进行绩效考核评价"⟩
theorem rule_bd0e0ea9d2b9_24 (e : Evidence) :
    review check_bd0e0ea9d2b9_24 e = outcome .duty (e check_bd0e0ea9d2b9_24).performed ∧
      outcome .duty (e check_bd0e0ea9d2b9_24).performed ≠ .pending ↔
    corresponds check_bd0e0ea9d2b9_24 e ∧ outcome .duty (e check_bd0e0ea9d2b9_24).performed ≠ .pending :=
  review_iff check_bd0e0ea9d2b9_24 e
example : tests check_bd0e0ea9d2b9_24 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三十八条（节选）　县级人民政府农业农村主管部门应当会同乡镇人民政府，建立农民专业合作社辅导员队伍。
会同办理义务核对
-/
def check_fdf7ffda665f_38 : Rule := ⟨"", "县级人民政府农业农村主管部门", .duty, .joint, "乡镇人民政府", "建立农民专业合作社辅导员队伍"⟩
theorem rule_fdf7ffda665f_38 (e : Evidence) :
    review check_fdf7ffda665f_38 e = outcome .duty (e check_fdf7ffda665f_38).performed ∧
      outcome .duty (e check_fdf7ffda665f_38).performed ≠ .pending ↔
    corresponds check_fdf7ffda665f_38 e ∧ outcome .duty (e check_fdf7ffda665f_38).performed ≠ .pending :=
  review_iff check_fdf7ffda665f_38 e
example : tests check_fdf7ffda665f_38 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十九条（节选）　重点专项规划草案由发展改革部门会同规划拟订部门报送本级人民政府集体讨论后作出决定；
会同分工核对
-/
def check_e55bd150b552_19 : Rule := ⟨"重点专项规划草案", "发展改革部门", .assignment, .joint, "规划拟订部门", "报送本级人民政府集体讨论后作出决定"⟩
theorem rule_e55bd150b552_19 (e : Evidence) :
    review check_e55bd150b552_19 e = outcome .assignment (e check_e55bd150b552_19).performed ∧
      outcome .assignment (e check_e55bd150b552_19).performed ≠ .pending ↔
    corresponds check_e55bd150b552_19 e ∧ outcome .assignment (e check_e55bd150b552_19).performed ≠ .pending :=
  review_iff check_e55bd150b552_19 e
example : tests check_e55bd150b552_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第二十五条（节选）　国土空间规划与同级发展规划，或者专项规划、区域规划与同级国土空间规划不一致的，由发展改革、自然资源部门会同有关部门研究协调，提出建议方案；
会同分工核对
-/
def check_e55bd150b552_25 : Rule := ⟨"国土空间规划与同级发展规划，或者专项规划、区域规划与同级国土空间规划不一致的，", "发展改革、自然资源部门", .assignment, .joint, "有关部门", "研究协调，提出建议方案"⟩
theorem rule_e55bd150b552_25 (e : Evidence) :
    review check_e55bd150b552_25 e = outcome .assignment (e check_e55bd150b552_25).performed ∧
      outcome .assignment (e check_e55bd150b552_25).performed ≠ .pending ↔
    corresponds check_e55bd150b552_25 e ∧ outcome .assignment (e check_e55bd150b552_25).performed ≠ .pending :=
  review_iff check_e55bd150b552_25 e
example : tests check_e55bd150b552_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十五条（节选）　建立高新技术产业统计调查制度，并将其纳入科技进步统计监测体系，由各级科技行政部门、统计部门会同有关部门组织实施。
会同分工核对
-/
def check_84326c0042c0_25 : Rule := ⟨"建立高新技术产业统计调查制度，并将其纳入科技进步统计监测体系，", "各级科技行政部门、统计部门", .assignment, .joint, "有关部门", "组织实施"⟩
theorem rule_84326c0042c0_25 (e : Evidence) :
    review check_84326c0042c0_25 e = outcome .assignment (e check_84326c0042c0_25).performed ∧
      outcome .assignment (e check_84326c0042c0_25).performed ≠ .pending ↔
    corresponds check_84326c0042c0_25 e ∧ outcome .assignment (e check_84326c0042c0_25).performed ≠ .pending :=
  review_iff check_84326c0042c0_25 e
example : tests check_84326c0042c0_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十三条（节选）　对接收登记的审查建议，由备案审查工作机构会同相关委员会进行审查处理。
会同分工核对
-/
def check_9e5d8d8cfb92_23 : Rule := ⟨"对接收登记的审查建议，", "备案审查工作机构", .assignment, .joint, "相关委员会", "进行审查处理"⟩
theorem rule_9e5d8d8cfb92_23 (e : Evidence) :
    review check_9e5d8d8cfb92_23 e = outcome .assignment (e check_9e5d8d8cfb92_23).performed ∧
      outcome .assignment (e check_9e5d8d8cfb92_23).performed ≠ .pending ↔
    corresponds check_9e5d8d8cfb92_23 e ∧ outcome .assignment (e check_9e5d8d8cfb92_23).performed ≠ .pending :=
  review_iff check_9e5d8d8cfb92_23 e
example : tests check_9e5d8d8cfb92_23 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十二条（节选）　允许开采量由省水行政主管部门会同省自然资源主管部门根据地下水开采状况、地下水位变化、地面沉降及其他地质灾害、地表水源替代等情况确定。
会同分工核对
-/
def check_e47db444bd04_32 : Rule := ⟨"允许开采量", "省水行政主管部门", .assignment, .joint, "省自然资源主管部门", "根据地下水开采状况、地下水位变化、地面沉降及其他地质灾害、地表水源替代等情况确定"⟩
theorem rule_e47db444bd04_32 (e : Evidence) :
    review check_e47db444bd04_32 e = outcome .assignment (e check_e47db444bd04_32).performed ∧
      outcome .assignment (e check_e47db444bd04_32).performed ≠ .pending ↔
    corresponds check_e47db444bd04_32 e ∧ outcome .assignment (e check_e47db444bd04_32).performed ≠ .pending :=
  review_iff check_e47db444bd04_32 e
example : tests check_e47db444bd04_32 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第二十五条（节选）　基本农田的再造和建设，由土地管理部门会同农业有关行政主管部门组织实施。
会同分工核对
-/
def check_34af40edb745_25 : Rule := ⟨"基本农田的再造和建设，", "土地管理部门", .assignment, .joint, "农业有关行政主管部门", "组织实施"⟩
theorem rule_34af40edb745_25 (e : Evidence) :
    review check_34af40edb745_25 e = outcome .assignment (e check_34af40edb745_25).performed ∧
      outcome .assignment (e check_34af40edb745_25).performed ≠ .pending ↔
    corresponds check_34af40edb745_25 e ∧ outcome .assignment (e check_34af40edb745_25).performed ≠ .pending :=
  review_iff check_34af40edb745_25 e
example : tests check_34af40edb745_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第十条（节选）　太湖风景名胜区详细规划由省建设主管部门会同有关设区的市、县（市）人民政府组织编制，报国务院建设主管部门审批。
会同分工核对
-/
def check_7cb34833cf75_10 : Rule := ⟨"太湖风景名胜区详细规划", "省建设主管部门", .assignment, .joint, "有关设区的市、县（市）人民政府", "组织编制，报国务院建设主管部门审批"⟩
theorem rule_7cb34833cf75_10 (e : Evidence) :
    review check_7cb34833cf75_10 e = outcome .assignment (e check_7cb34833cf75_10).performed ∧
      outcome .assignment (e check_7cb34833cf75_10).performed ≠ .pending ↔
    corresponds check_7cb34833cf75_10 e ∧ outcome .assignment (e check_7cb34833cf75_10).performed ≠ .pending :=
  review_iff check_7cb34833cf75_10 e
example : tests check_7cb34833cf75_10 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十一条（节选）　运输机场电磁环境保护区域由运输机场所在地无线电管理机构会同地区民用航空管理机构按照国家无线电管理的有关规定和标准确定并公布。
会同分工核对
-/
def check_7995fee0d640_31 : Rule := ⟨"运输机场电磁环境保护区域", "运输机场所在地无线电管理机构", .assignment, .joint, "地区民用航空管理机构", "按照国家无线电管理的有关规定和标准确定并公布"⟩
theorem rule_7995fee0d640_31 (e : Evidence) :
    review check_7995fee0d640_31 e = outcome .assignment (e check_7995fee0d640_31).performed ∧
      outcome .assignment (e check_7995fee0d640_31).performed ≠ .pending ↔
    corresponds check_7995fee0d640_31 e ∧ outcome .assignment (e check_7995fee0d640_31).performed ≠ .pending :=
  review_iff check_7995fee0d640_31 e
example : tests check_7995fee0d640_31 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二十一条（节选）　全省和跨设区的市的水资源调查评价工作由省水行政主管部门会同有关部门组织，具体工作由具有相应技术能力的单位承担。
会同分工核对
-/
def check_ea3356327426_21 : Rule := ⟨"全省和跨设区的市的水资源调查评价工作", "省水行政主管部门", .assignment, .joint, "有关部门", "组织，具体工作由具有相应技术能力的单位承担"⟩
theorem rule_ea3356327426_21 (e : Evidence) :
    review check_ea3356327426_21 e = outcome .assignment (e check_ea3356327426_21).performed ∧
      outcome .assignment (e check_ea3356327426_21).performed ≠ .pending ↔
    corresponds check_ea3356327426_21 e ∧ outcome .assignment (e check_ea3356327426_21).performed ≠ .pending :=
  review_iff check_ea3356327426_21 e
example : tests check_ea3356327426_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第九条（节选）　湖泊禁采区由水行政主管部门会同交通运输、自然资源、农业农村等有关部门按照防洪和水资源保护要求，在科学论证的基础上划定，并予公告。
会同分工核对
-/
def check_d6e230d5e98c_9 : Rule := ⟨"湖泊禁采区", "水行政主管部门", .assignment, .joint, "交通运输、自然资源、农业农村等有关部门", "按照防洪和水资源保护要求，在科学论证的基础上划定，并予公告"⟩
theorem rule_d6e230d5e98c_9 (e : Evidence) :
    review check_d6e230d5e98c_9 e = outcome .assignment (e check_d6e230d5e98c_9).performed ∧
      outcome .assignment (e check_d6e230d5e98c_9).performed ≠ .pending ↔
    corresponds check_d6e230d5e98c_9 e ∧ outcome .assignment (e check_d6e230d5e98c_9).performed ≠ .pending :=
  review_iff check_d6e230d5e98c_9 e
example : tests check_d6e230d5e98c_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十二条（节选）　实行告知承诺的具体事项清单，由政务服务管理部门会同有关主管部门依法确定，并向社会公布。
会同分工核对
-/
def check_9058c6e11002_82 : Rule := ⟨"实行告知承诺的具体事项清单，", "政务服务管理部门", .assignment, .joint, "有关主管部门", "依法确定，并向社会公布"⟩
theorem rule_9058c6e11002_82 (e : Evidence) :
    review check_9058c6e11002_82 e = outcome .assignment (e check_9058c6e11002_82).performed ∧
      outcome .assignment (e check_9058c6e11002_82).performed ≠ .pending ↔
    corresponds check_9058c6e11002_82 e ∧ outcome .assignment (e check_9058c6e11002_82).performed ≠ .pending :=
  review_iff check_9058c6e11002_82 e
example : tests check_9058c6e11002_82 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第十二条（节选）　具体名录由省发展改革、工业和信息化部门会同省生态环境主管部门制定公布并监督执行。
会同分工核对
-/
def check_d9f6219c5c9a_12 : Rule := ⟨"具体名录", "省发展改革、工业和信息化部门", .assignment, .joint, "省生态环境主管部门", "制定公布并监督执行"⟩
theorem rule_d9f6219c5c9a_12 (e : Evidence) :
    review check_d9f6219c5c9a_12 e = outcome .assignment (e check_d9f6219c5c9a_12).performed ∧
      outcome .assignment (e check_d9f6219c5c9a_12).performed ≠ .pending ↔
    corresponds check_d9f6219c5c9a_12 e ∧ outcome .assignment (e check_d9f6219c5c9a_12).performed ≠ .pending :=
  review_iff check_d9f6219c5c9a_12 e
example : tests check_d9f6219c5c9a_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
