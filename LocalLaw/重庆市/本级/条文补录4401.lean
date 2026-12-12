import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十八条（节选）　在发现重要文物的区域，市文物行政部门可以会同市规划行政部门划定禁建区。
会同办理许可核对
-/
def check_03ddb6e88d9a_18 : Rule := ⟨"在发现重要文物的区域，", "市文物行政部门", .option, .joint, "市规划行政部门", "划定禁建区"⟩
theorem rule_03ddb6e88d9a_18 (e : Evidence) :
    review check_03ddb6e88d9a_18 e = outcome .option (e check_03ddb6e88d9a_18).performed ∧
      outcome .option (e check_03ddb6e88d9a_18).performed ≠ .pending ↔
    corresponds check_03ddb6e88d9a_18 e ∧ outcome .option (e check_03ddb6e88d9a_18).performed ≠ .pending :=
  review_iff check_03ddb6e88d9a_18 e
example : tests check_03ddb6e88d9a_18 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十二条（节选）　政府投资的水土流失治理工程由市、区县（自治县）水行政主管部门会同发展改革、财政等有关部门组织验收并建立档案，树立标志，落实管护主体。
会同分工核对
-/
def check_8216a44c56b8_32 : Rule := ⟨"政府投资的水土流失治理工程", "市、区县（自治县）水行政主管部门", .assignment, .joint, "发展改革、财政等有关部门", "组织验收并建立档案，树立标志，落实管护主体"⟩
theorem rule_8216a44c56b8_32 (e : Evidence) :
    review check_8216a44c56b8_32 e = outcome .assignment (e check_8216a44c56b8_32).performed ∧
      outcome .assignment (e check_8216a44c56b8_32).performed ≠ .pending ↔
    corresponds check_8216a44c56b8_32 e ∧ outcome .assignment (e check_8216a44c56b8_32).performed ≠ .pending :=
  review_iff check_8216a44c56b8_32 e
example : tests check_8216a44c56b8_32 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五十七条（节选）　区县（自治县）环保、建设等主管部门应当配合市容环境卫生主管部门，对辖区内的粪便处理设施进行统一登记，建卡管理。
配合办理义务核对
-/
def check_2d3be3925d68_57 : Rule := ⟨"", "区县（自治县）环保、建设等主管部门", .duty, .cooperate, "市容环境卫生主管部门", "对辖区内的粪便处理设施进行统一登记，建卡管理"⟩
theorem rule_2d3be3925d68_57 (e : Evidence) :
    review check_2d3be3925d68_57 e = outcome .duty (e check_2d3be3925d68_57).performed ∧
      outcome .duty (e check_2d3be3925d68_57).performed ≠ .pending ↔
    corresponds check_2d3be3925d68_57 e ∧ outcome .duty (e check_2d3be3925d68_57).performed ≠ .pending :=
  review_iff check_2d3be3925d68_57 e
example : tests check_2d3be3925d68_57 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第八条（节选）　地方建筑节能标准由市住房城乡建设主管部门会同市标准化行政主管部门组织制定，按法定程序发布。
会同分工核对
-/
def check_16d9b2888cc0_8 : Rule := ⟨"地方建筑节能标准", "市住房城乡建设主管部门", .assignment, .joint, "市标准化行政主管部门", "组织制定，按法定程序发布"⟩
theorem rule_16d9b2888cc0_8 (e : Evidence) :
    review check_16d9b2888cc0_8 e = outcome .assignment (e check_16d9b2888cc0_8).performed ∧
      outcome .assignment (e check_16d9b2888cc0_8).performed ≠ .pending ↔
    corresponds check_16d9b2888cc0_8 e ∧ outcome .assignment (e check_16d9b2888cc0_8).performed ≠ .pending :=
  review_iff check_16d9b2888cc0_8 e
example : tests check_16d9b2888cc0_8 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十九条（节选）　招标人、投标人、招标代理机构、招标投标交易场所运行服务机构、电子招标投标交易系统的开发建设或者运营机构等相关单位应当配合发展改革部门实施的监督检查，如实提供有关资料和情况。
配合办理义务核对
-/
def check_52e643524797_69 : Rule := ⟨"", "招标人、投标人、招标代理机构、招标投标交易场所运行服务机构、电子招标投标交易系统的开发建设或者运营机构等相关单位", .duty, .cooperate, "发展改革部门", "实施的监督检查，如实提供有关资料和情况"⟩
theorem rule_52e643524797_69 (e : Evidence) :
    review check_52e643524797_69 e = outcome .duty (e check_52e643524797_69).performed ∧
      outcome .duty (e check_52e643524797_69).performed ≠ .pending ↔
    corresponds check_52e643524797_69 e ∧ outcome .duty (e check_52e643524797_69).performed ≠ .pending :=
  review_iff check_52e643524797_69 e
example : tests check_52e643524797_69 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十三条（节选）　村镇供水工程由区县（自治县）水行政主管部门会同有关部门按照规定组织验收。
会同分工核对
-/
def check_c4c5ea623b58_13 : Rule := ⟨"村镇供水工程", "区县（自治县）水行政主管部门", .assignment, .joint, "有关部门", "按照规定组织验收"⟩
theorem rule_c4c5ea623b58_13 (e : Evidence) :
    review check_c4c5ea623b58_13 e = outcome .assignment (e check_c4c5ea623b58_13).performed ∧
      outcome .assignment (e check_c4c5ea623b58_13).performed ≠ .pending ↔
    corresponds check_c4c5ea623b58_13 e ∧ outcome .assignment (e check_c4c5ea623b58_13).performed ≠ .pending :=
  review_iff check_c4c5ea623b58_13 e
example : tests check_c4c5ea623b58_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四十八条（节选）　特种设备发生较大事故，由市特种设备安全监督管理部门会同有关部门组织事故调查组进行调查；
会同分工核对
-/
def check_27101f8a98b3_48 : Rule := ⟨"特种设备发生较大事故，", "市特种设备安全监督管理部门", .assignment, .joint, "有关部门", "组织事故调查组进行调查"⟩
theorem rule_27101f8a98b3_48 (e : Evidence) :
    review check_27101f8a98b3_48 e = outcome .assignment (e check_27101f8a98b3_48).performed ∧
      outcome .assignment (e check_27101f8a98b3_48).performed ≠ .pending ↔
    corresponds check_27101f8a98b3_48 e ∧ outcome .assignment (e check_27101f8a98b3_48).performed ≠ .pending :=
  review_iff check_27101f8a98b3_48 e
example : tests check_27101f8a98b3_48 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十六条（节选）　市生态环境主管部门应当会同有关部门，根据区域经济社会发展水平、生态环境质量状况、实际排污情况和国家对本市重点污染物排放总量控制要求，拟订本市重点污染物排放指标分解方案，经市人民政府批准后下达区县（自治县）。
会同办理义务核对
-/
def check_35b3ceb95a12_26 : Rule := ⟨"", "市生态环境主管部门", .duty, .joint, "有关部门", "根据区域经济社会发展水平、生态环境质量状况、实际排污情况和国家对本市重点污染物排放总量控制要求，拟订本市重点污染物排放指标分解方案，经市人民政府批准后下达区县（自治县）"⟩
theorem rule_35b3ceb95a12_26 (e : Evidence) :
    review check_35b3ceb95a12_26 e = outcome .duty (e check_35b3ceb95a12_26).performed ∧
      outcome .duty (e check_35b3ceb95a12_26).performed ≠ .pending ↔
    corresponds check_35b3ceb95a12_26 e ∧ outcome .duty (e check_35b3ceb95a12_26).performed ≠ .pending :=
  review_iff check_35b3ceb95a12_26 e
example : tests check_35b3ceb95a12_26 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十四条（节选）　社会保障卡一卡通应用事项清单由市人力资源和社会保障部门会同有关部门编制，报市人民政府同意后公布实施。
会同分工核对
-/
def check_c0ee4c4494de_14 : Rule := ⟨"社会保障卡一卡通应用事项清单", "市人力资源和社会保障部门", .assignment, .joint, "有关部门", "编制，报市人民政府同意后公布实施"⟩
theorem rule_c0ee4c4494de_14 (e : Evidence) :
    review check_c0ee4c4494de_14 e = outcome .assignment (e check_c0ee4c4494de_14).performed ∧
      outcome .assignment (e check_c0ee4c4494de_14).performed ≠ .pending ↔
    corresponds check_c0ee4c4494de_14 e ∧ outcome .assignment (e check_c0ee4c4494de_14).performed ≠ .pending :=
  review_iff check_c0ee4c4494de_14 e
example : tests check_c0ee4c4494de_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十五条（节选）　重点用能单位名单由市节能主管部门会同有关部门确定并定期公布。
会同分工核对
-/
def check_e23e4cd68bef_25 : Rule := ⟨"重点用能单位名单", "市节能主管部门", .assignment, .joint, "有关部门", "确定并定期公布"⟩
theorem rule_e23e4cd68bef_25 (e : Evidence) :
    review check_e23e4cd68bef_25 e = outcome .assignment (e check_e23e4cd68bef_25).performed ∧
      outcome .assignment (e check_e23e4cd68bef_25).performed ≠ .pending ↔
    corresponds check_e23e4cd68bef_25 e ∧ outcome .assignment (e check_e23e4cd68bef_25).performed ≠ .pending :=
  review_iff check_e23e4cd68bef_25 e
example : tests check_e23e4cd68bef_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第十八条（节选）　对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，文化主管部门可以会同相关部门制定专项保护规划，实行区域性整体保护。
会同办理许可核对
-/
def check_004e049e1fa0_18 : Rule := ⟨"对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，", "文化主管部门", .option, .joint, "相关部门", "制定专项保护规划，实行区域性整体保护"⟩
theorem rule_004e049e1fa0_18 (e : Evidence) :
    review check_004e049e1fa0_18 e = outcome .option (e check_004e049e1fa0_18).performed ∧
      outcome .option (e check_004e049e1fa0_18).performed ≠ .pending ↔
    corresponds check_004e049e1fa0_18 e ∧ outcome .option (e check_004e049e1fa0_18).performed ≠ .pending :=
  review_iff check_004e049e1fa0_18 e
example : tests check_004e049e1fa0_18 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
