import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第十二条（节选）　省人民政府自然资源主管部门、大数据主管部门应当会同有关部门推动卫星导航定位基准站网站点及其配套设施建设，提供卫星导航定位基准信息公共服务，加快卫星通信大数据应用发展。
会同办理义务核对
-/
def check_ab2b47c563df_12 : Rule := ⟨"", "省人民政府自然资源主管部门、大数据主管部门", .duty, .joint, "有关部门", "推动卫星导航定位基准站网站点及其配套设施建设，提供卫星导航定位基准信息公共服务，加快卫星通信大数据应用发展"⟩
theorem rule_ab2b47c563df_12 (e : Evidence) :
    review check_ab2b47c563df_12 e = outcome .duty (e check_ab2b47c563df_12).performed ∧
      outcome .duty (e check_ab2b47c563df_12).performed ≠ .pending ↔
    corresponds check_ab2b47c563df_12 e ∧ outcome .duty (e check_ab2b47c563df_12).performed ≠ .pending :=
  review_iff check_ab2b47c563df_12 e
example : tests check_ab2b47c563df_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四十条（节选）　司法鉴定收费标准由省人民政府价格主管部门会同同级司法行政部门制定，向社会公布，并根据经济社会的发展情况实行动态调整。
会同分工核对
-/
def check_7c4598d5db53_40 : Rule := ⟨"司法鉴定收费标准", "省人民政府价格主管部门", .assignment, .joint, "同级司法行政部门", "制定，向社会公布，并根据经济社会的发展情况实行动态调整"⟩
theorem rule_7c4598d5db53_40 (e : Evidence) :
    review check_7c4598d5db53_40 e = outcome .assignment (e check_7c4598d5db53_40).performed ∧
      outcome .assignment (e check_7c4598d5db53_40).performed ≠ .pending ↔
    corresponds check_7c4598d5db53_40 e ∧ outcome .assignment (e check_7c4598d5db53_40).performed ≠ .pending :=
  review_iff check_7c4598d5db53_40 e
example : tests check_7c4598d5db53_40 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十二条（节选）　有关法规具体问题的询问，由法制委员会会同有关专门委员会进行研究，予以答复；
会同分工核对
-/
def check_3f94a88eb82f_62 : Rule := ⟨"有关法规具体问题的询问，", "法制委员会", .assignment, .joint, "有关专门委员会", "进行研究，予以答复"⟩
theorem rule_3f94a88eb82f_62 (e : Evidence) :
    review check_3f94a88eb82f_62 e = outcome .assignment (e check_3f94a88eb82f_62).performed ∧
      outcome .assignment (e check_3f94a88eb82f_62).performed ≠ .pending ↔
    corresponds check_3f94a88eb82f_62 e ∧ outcome .assignment (e check_3f94a88eb82f_62).performed ≠ .pending :=
  review_iff check_3f94a88eb82f_62 e
example : tests check_3f94a88eb82f_62 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第五条（节选）　省、市州人民政府发展改革部门应当会同有关部门，按照政府主导、共建共享、公益服务、便民利民的原则，推动建立本地区统一的招标投标公共服务平台，为招标投标交易平台、招标投标活动当事人、社会公众和行政监督部门、监察机关等提供信息服务。
会同办理义务核对
-/
def check_f3c80488bb5b_5 : Rule := ⟨"", "省、市州人民政府发展改革部门", .duty, .joint, "有关部门", "按照政府主导、共建共享、公益服务、便民利民的原则，推动建立本地区统一的招标投标公共服务平台，为招标投标交易平台、招标投标活动当事人、社会公众和行政监督部门、监察机关等提供信息服务"⟩
theorem rule_f3c80488bb5b_5 (e : Evidence) :
    review check_f3c80488bb5b_5 e = outcome .duty (e check_f3c80488bb5b_5).performed ∧
      outcome .duty (e check_f3c80488bb5b_5).performed ≠ .pending ↔
    corresponds check_f3c80488bb5b_5 e ∧ outcome .duty (e check_f3c80488bb5b_5).performed ≠ .pending :=
  review_iff check_f3c80488bb5b_5 e
example : tests check_f3c80488bb5b_5 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十一条（节选）　县级以上人民政府生态环境主管部门可以会同国土资源、水行政等有关主管部门编制地下水污染防治规划，并报同级人民政府批准。
会同办理许可核对
-/
def check_065fd24002b8_11 : Rule := ⟨"", "县级以上人民政府生态环境主管部门", .option, .joint, "国土资源、水行政等有关主管部门", "编制地下水污染防治规划，并报同级人民政府批准"⟩
theorem rule_065fd24002b8_11 (e : Evidence) :
    review check_065fd24002b8_11 e = outcome .option (e check_065fd24002b8_11).performed ∧
      outcome .option (e check_065fd24002b8_11).performed ≠ .pending ↔
    corresponds check_065fd24002b8_11 e ∧ outcome .option (e check_065fd24002b8_11).performed ≠ .pending :=
  review_iff check_065fd24002b8_11 e
example : tests check_065fd24002b8_11 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第十七条（节选）　政府储备粮的收购和轮换，由县级以上人民政府粮食行政管理部门会同有关部门采取公开招标、竞价方式进行；
会同分工核对
-/
def check_4955515a8833_17 : Rule := ⟨"政府储备粮的收购和轮换，", "县级以上人民政府粮食行政管理部门", .assignment, .joint, "有关部门", "采取公开招标、竞价方式进行"⟩
theorem rule_4955515a8833_17 (e : Evidence) :
    review check_4955515a8833_17 e = outcome .assignment (e check_4955515a8833_17).performed ∧
      outcome .assignment (e check_4955515a8833_17).performed ≠ .pending ↔
    corresponds check_4955515a8833_17 e ∧ outcome .assignment (e check_4955515a8833_17).performed ≠ .pending :=
  review_iff check_4955515a8833_17 e
example : tests check_4955515a8833_17 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
