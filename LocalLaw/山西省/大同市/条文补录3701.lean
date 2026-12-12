import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十一条（节选）　市人民代表大会常务委员会在市人民代表大会闭会期间，应当选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地安排听取和审议市人民政府、市中级人民法院和市人民检察院的专项工作报告。
期间履责分支核对
-/
def check_d204bd00ac2f_11 : Rule := ⟨"市人民代表大会常务委员会在市人民代表大会闭会期间", .during, "", .duty, "选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地安排听取和审议市人民政府、市中级人民法院和市人民检察院的专项工作报告"⟩
theorem rule_d204bd00ac2f_11 (e : Evidence) :
    favorable (review check_d204bd00ac2f_11 e) ↔ supported check_d204bd00ac2f_11 e :=
  review_iff check_d204bd00ac2f_11 e
example : tests check_d204bd00ac2f_11 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第二十二条（节选）　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中需要作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_d204bd00ac2f_22 : Rule := ⟨"国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "市人民政府", .duty, "将调整方案提请市人民代表大会常务委员会审查和批准"⟩
theorem rule_d204bd00ac2f_22 (e : Evidence) :
    favorable (review check_d204bd00ac2f_22 e) ↔ supported check_d204bd00ac2f_22 e :=
  review_iff check_d204bd00ac2f_22 e
example : tests check_d204bd00ac2f_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十七条（节选）　视察结束后，应当写出视察报告，报市人民代表大会常务委员会。
事后履责分支核对
-/
def check_d204bd00ac2f_57 : Rule := ⟨"视察结束后", .after, "", .duty, "写出视察报告，报市人民代表大会常务委员会"⟩
theorem rule_d204bd00ac2f_57 (e : Evidence) :
    favorable (review check_d204bd00ac2f_57 e) ↔ supported check_d204bd00ac2f_57 e :=
  review_iff check_d204bd00ac2f_57 e
example : tests check_d204bd00ac2f_57 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十八条（节选）　市人民代表大会常务委员会会议审议议案和有关报告时，市人民政府或者有关部门、市中级人民法院或者市人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_d204bd00ac2f_58 : Rule := ⟨"市人民代表大会常务委员会会议审议议案和有关报告时", .atEvent, "市人民政府或者有关部门、市中级人民法院或者市人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_d204bd00ac2f_58 (e : Evidence) :
    favorable (review check_d204bd00ac2f_58 e) ↔ supported check_d204bd00ac2f_58 e :=
  review_iff check_d204bd00ac2f_58 e
example : tests check_d204bd00ac2f_58 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十四条（节选）　常务委员会分组会议审议议案或者报告时，有关单位应当派人到会听取意见，回答询问。
当时履责分支核对
-/
def check_37b178b023ed_24 : Rule := ⟨"常务委员会分组会议审议议案或者报告时", .atEvent, "有关单位", .duty, "派人到会听取意见，回答询问"⟩
theorem rule_37b178b023ed_24 (e : Evidence) :
    favorable (review check_37b178b023ed_24 e) ↔ supported check_37b178b023ed_24 e :=
  review_iff check_37b178b023ed_24 e
example : tests check_37b178b023ed_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十八条（节选）　代表大会选举或者通过的市级国家机关组成人员，依照法定程序产生后，应当进行宪法宣誓。
事后履责分支核对
-/
def check_c1021ec9d121_48 : Rule := ⟨"代表大会选举或者通过的市级国家机关组成人员，依照法定程序产生后", .after, "", .duty, "进行宪法宣誓"⟩
theorem rule_c1021ec9d121_48 (e : Evidence) :
    favorable (review check_c1021ec9d121_48 e) ↔ supported check_c1021ec9d121_48 e :=
  review_iff check_c1021ec9d121_48 e
example : tests check_c1021ec9d121_48 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十八条（节选）　承办单位在办理代表建议、批评和意见过程中，应当加强与提出相关建议、批评和意见的代表的沟通、联系，通过走访、调研、座谈等多种方式，充分听取代表对办理工作的意见。
期间履责分支核对
-/
def check_d7a4c312e6e7_38 : Rule := ⟨"承办单位在办理代表建议、批评和意见过程中", .during, "", .duty, "加强与提出相关建议、批评和意见的代表的沟通、联系，通过走访、调研、座谈等多种方式，充分听取代表对办理工作的意见"⟩
theorem rule_d7a4c312e6e7_38 (e : Evidence) :
    favorable (review check_d7a4c312e6e7_38 e) ↔ supported check_d7a4c312e6e7_38 e :=
  review_iff check_d7a4c312e6e7_38 e
example : tests check_d7a4c312e6e7_38 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十一条（节选）　因城乡建设确需拆除博物馆，或者改变其功能、用途的，应当坚持先建设后拆除的原则，并依照有关法律规定重建或者迁建。
条件履责分支核对
-/
def check_40e50f5f2d1b_11 : Rule := ⟨"因城乡建设确需拆除博物馆，或者改变其功能、用途的", .caseFact, "", .duty, "坚持先建设后拆除的原则，并依照有关法律规定重建或者迁建"⟩
theorem rule_40e50f5f2d1b_11 (e : Evidence) :
    favorable (review check_40e50f5f2d1b_11 e) ↔ supported check_40e50f5f2d1b_11 e :=
  review_iff check_40e50f5f2d1b_11 e
example : tests check_40e50f5f2d1b_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十一条（节选）　在城市、镇规划区内改变建筑物外形和色彩，设置户外广告、店名牌匾、雕塑、围墙、大门、建筑小品及夜景灯光等环境艺术设施的，建设单位或者个人应当向市、县城乡规划主管部门申请办理建设工程规划许可证。
条件履责分支核对
-/
def check_f61218c63b89_51 : Rule := ⟨"在城市、镇规划区内改变建筑物外形和色彩，设置户外广告、店名牌匾、雕塑、围墙、大门、建筑小品及夜景灯光等环境艺术设施的", .caseFact, "建设单位或者个人", .duty, "向市、县城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_f61218c63b89_51 (e : Evidence) :
    favorable (review check_f61218c63b89_51 e) ↔ supported check_f61218c63b89_51 e :=
  review_iff check_f61218c63b89_51 e
example : tests check_f61218c63b89_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十五条（节选）　修改乡规划和村庄规划的，应当按照本条例第二十条规定的审批程序报批。
条件履责分支核对
-/
def check_f61218c63b89_65 : Rule := ⟨"修改乡规划和村庄规划的", .caseFact, "", .duty, "按照本条例第二十条规定的审批程序报批"⟩
theorem rule_f61218c63b89_65 (e : Evidence) :
    favorable (review check_f61218c63b89_65 e) ↔ supported check_f61218c63b89_65 e :=
  review_iff check_f61218c63b89_65 e
example : tests check_f61218c63b89_65 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十条（节选）　城市供水企业的工作人员因抄表、检查、检测、维修、更换用水设施等目的，需要进入用户住所时，应当征得用户同意，并出示有效工作证件。
当时履责分支核对
-/
def check_5134dad0058b_30 : Rule := ⟨"城市供水企业的工作人员因抄表、检查、检测、维修、更换用水设施等目的，需要进入用户住所时", .atEvent, "", .duty, "征得用户同意，并出示有效工作证件"⟩
theorem rule_5134dad0058b_30 (e : Evidence) :
    favorable (review check_5134dad0058b_30 e) ↔ supported check_5134dad0058b_30 e :=
  review_iff check_5134dad0058b_30 e
example : tests check_5134dad0058b_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十一条（节选）　养犬人放弃饲养或者因不符合条件无法办理养犬登记的，应当将犬只转让、送交他人饲养，或者送交犬只收容留检机构、民间犬只救助机构。
条件履责分支核对
-/
def check_5432534a8641_31 : Rule := ⟨"养犬人放弃饲养或者因不符合条件无法办理养犬登记的", .caseFact, "", .duty, "将犬只转让、送交他人饲养，或者送交犬只收容留检机构、民间犬只救助机构"⟩
theorem rule_5432534a8641_31 (e : Evidence) :
    favorable (review check_5432534a8641_31 e) ↔ supported check_5432534a8641_31 e :=
  review_iff check_5432534a8641_31 e
example : tests check_5432534a8641_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十九条（节选）　在山区、塬区、丘陵区、风沙区、河谷川道区以及水土保持规划确定的容易发生水土流失的区域开办生产建设项目，扰动地表、损坏地貌植被，不能恢复原有水土保持功能的，应当按照规定缴纳水土保持补偿费，专项用于水土流失预防和治理。
条件履责分支核对
-/
def check_361576ddd06d_19 : Rule := ⟨"在山区、塬区、丘陵区、风沙区、河谷川道区以及水土保持规划确定的容易发生水土流失的区域开办生产建设项目，扰动地表、损坏地貌植被，不能恢复原有水土保持功能的", .caseFact, "", .duty, "按照规定缴纳水土保持补偿费，专项用于水土流失预防和治理"⟩
theorem rule_361576ddd06d_19 (e : Evidence) :
    favorable (review check_361576ddd06d_19 e) ↔ supported check_361576ddd06d_19 e :=
  review_iff check_361576ddd06d_19 e
example : tests check_361576ddd06d_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第十五条（节选）　因国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等，确需占用湿地的，建设项目规划选址、选线审批或者核准时，用地单位或者个人应当依法办理相关手续。
当时履责分支核对
-/
def check_cf50ac249548_15 : Rule := ⟨"因国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等，确需占用湿地的，建设项目规划选址、选线审批或者核准时", .atEvent, "用地单位或者个人", .duty, "依法办理相关手续"⟩
theorem rule_cf50ac249548_15 (e : Evidence) :
    favorable (review check_cf50ac249548_15 e) ↔ supported check_cf50ac249548_15 e :=
  review_iff check_cf50ac249548_15 e
example : tests check_cf50ac249548_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二十六条（节选）　压覆煤炭资源的建设项目，其压覆范围内已设置矿权的，在报规划和自然资源主管部门批准前，建设单位应当与采矿权人签订留设保安煤柱及资源补偿协议书。
事前履责分支核对
-/
def check_a58592d3c24a_26 : Rule := ⟨"压覆煤炭资源的建设项目，其压覆范围内已设置矿权的，在报规划和自然资源主管部门批准前", .before, "建设单位", .duty, "与采矿权人签订留设保安煤柱及资源补偿协议书"⟩
theorem rule_a58592d3c24a_26 (e : Evidence) :
    favorable (review check_a58592d3c24a_26 e) ↔ supported check_a58592d3c24a_26 e :=
  review_iff check_a58592d3c24a_26 e
example : tests check_a58592d3c24a_26 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
