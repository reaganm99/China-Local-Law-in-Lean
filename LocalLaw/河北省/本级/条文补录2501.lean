import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三条（节选）　自贸试验区应当全面落实国家京津冀协同发展战略和高标准高质量建设雄安新区要求，
办理程度核对
-/
def check_655c23a0381a_3 : Rule := ⟨"自贸试验区", .quality, "全面", "落实国家京津冀协同发展战略和高标准高质量建设雄安新区要求"⟩
theorem rule_655c23a0381a_3 (e : Evidence) :
    review check_655c23a0381a_3 e = .met ↔ fulfilled check_655c23a0381a_3 e :=
  met_iff check_655c23a0381a_3 e
example : tests check_655c23a0381a_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十六条（节选）　自贸试验区应当全面落实外商投资准入前国民待遇加负面清单管理制度，
办理程度核对
-/
def check_655c23a0381a_16 : Rule := ⟨"自贸试验区", .quality, "全面", "落实外商投资准入前国民待遇加负面清单管理制度"⟩
theorem rule_655c23a0381a_16 (e : Evidence) :
    review check_655c23a0381a_16 e = .met ↔ fulfilled check_655c23a0381a_16 e :=
  met_iff check_655c23a0381a_16 e
example : tests check_655c23a0381a_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第六条（节选）　塞罕坝机械林场以及周边区域相关森林、林木、林地、草原的经营管理单位和个人以及其他相关单位、个人,应当按照规定承担塞罕坝森林草原防火责任。
行动与明示依据核对
-/
def check_53829ec33b70_6 : Rule := ⟨"塞罕坝机械林场以及周边区域相关森林、林木、林地、草原的经营管理单位和个人以及其他相关单位、个人,", .reference, "按照规定", "承担塞罕坝森林草原防火责任"⟩
theorem rule_53829ec33b70_6 (e : Evidence) :
    review check_53829ec33b70_6 e = .met ↔ fulfilled check_53829ec33b70_6 e :=
  met_iff check_53829ec33b70_6 e
example : tests check_53829ec33b70_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第四十九条（节选）　专利代理机构及其工作人员，应当依法开展业务，
行动合法性核对
-/
def check_d0d27f7af7c3_49 : Rule := ⟨"专利代理机构及其工作人员，", .lawful, "依法", "开展业务"⟩
theorem rule_d0d27f7af7c3_49 (e : Evidence) :
    review check_d0d27f7af7c3_49 e = .met ↔ fulfilled check_d0d27f7af7c3_49 e :=
  met_iff check_d0d27f7af7c3_49 e
example : tests check_d0d27f7af7c3_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当严格落实全国统一的市场准入和市场监管制度，
办理程度核对
-/
def check_8d41e432a84e_36 : Rule := ⟨"县级以上人民政府及其有关部门", .quality, "严格", "落实全国统一的市场准入和市场监管制度"⟩
theorem rule_8d41e432a84e_36 (e : Evidence) :
    review check_8d41e432a84e_36 e = .met ↔ fulfilled check_8d41e432a84e_36 e :=
  met_iff check_8d41e432a84e_36 e
example : tests check_8d41e432a84e_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第三十五条（节选）　县级以上人民政府及其农业农村、文化和旅游等部门应当充分利用当地农业资源，
办理程度核对
-/
def check_8d090338a9f8_35 : Rule := ⟨"县级以上人民政府及其农业农村、文化和旅游等部门", .quality, "充分", "利用当地农业资源"⟩
theorem rule_8d090338a9f8_35 (e : Evidence) :
    review check_8d090338a9f8_35 e = .met ↔ fulfilled check_8d090338a9f8_35 e :=
  met_iff check_8d090338a9f8_35 e
example : tests check_8d090338a9f8_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三条（节选）　乡镇人民政府必须依法行使行政职权。
行动合法性核对
-/
def check_adb475454362_3 : Rule := ⟨"乡镇人民政府", .lawful, "依法", "行使行政职权"⟩
theorem rule_adb475454362_3 (e : Evidence) :
    review check_adb475454362_3 e = .met ↔ fulfilled check_adb475454362_3 e :=
  met_iff check_adb475454362_3 e
example : tests check_adb475454362_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第五条（节选）　工程建设、勘察、设计、施工、监理、咨询等各方主体应当严格遵守法律、法规的规定，
办理程度核对
-/
def check_3689c9359565_5 : Rule := ⟨"工程建设、勘察、设计、施工、监理、咨询等各方主体", .quality, "严格", "遵守法律、法规的规定"⟩
theorem rule_3689c9359565_5 (e : Evidence) :
    review check_3689c9359565_5 e = .met ↔ fulfilled check_3689c9359565_5 e :=
  met_iff check_3689c9359565_5 e
example : tests check_3689c9359565_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十七条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_e331197abdc3_27 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_e331197abdc3_27 (e : Evidence) :
    review check_e331197abdc3_27 e = .met ↔ fulfilled check_e331197abdc3_27 e :=
  met_iff check_e331197abdc3_27 e
example : tests check_e331197abdc3_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第八条（节选）　经营者应当严格执行明码标价规定，
办理程度核对
-/
def check_5c978e7381f0_8 : Rule := ⟨"经营者", .quality, "严格", "执行明码标价规定"⟩
theorem rule_5c978e7381f0_8 (e : Evidence) :
    review check_5c978e7381f0_8 e = .met ↔ fulfilled check_5c978e7381f0_8 e :=
  met_iff check_5c978e7381f0_8 e
example : tests check_5c978e7381f0_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第六条（节选）　职工应当依法行使民主权利，
行动合法性核对
-/
def check_0137303619b7_6 : Rule := ⟨"职工", .lawful, "依法", "行使民主权利"⟩
theorem rule_0137303619b7_6 (e : Evidence) :
    review check_0137303619b7_6 e = .met ↔ fulfilled check_0137303619b7_6 e :=
  met_iff check_0137303619b7_6 e
example : tests check_0137303619b7_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十七条（节选）　县级以上总工会竞赛经费使用应当依法接受监督。
行动合法性核对
-/
def check_a2bb8f6914d8_17 : Rule := ⟨"县级以上总工会竞赛经费使用", .lawful, "依法", "接受监督"⟩
theorem rule_a2bb8f6914d8_17 (e : Evidence) :
    review check_a2bb8f6914d8_17 e = .met ↔ fulfilled check_a2bb8f6914d8_17 e :=
  met_iff check_a2bb8f6914d8_17 e
example : tests check_a2bb8f6914d8_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第二十九条（节选）　国家机关工作人员应当依法履行职责，
行动合法性核对
-/
def check_3fa898fd068d_29 : Rule := ⟨"国家机关工作人员", .lawful, "依法", "履行职责"⟩
theorem rule_3fa898fd068d_29 (e : Evidence) :
    review check_3fa898fd068d_29 e = .met ↔ fulfilled check_3fa898fd068d_29 e :=
  met_iff check_3fa898fd068d_29 e
example : tests check_3fa898fd068d_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第五十条（节选）　人民法院应当依法优化破产案件程序，
行动合法性核对
-/
def check_3fa898fd068d_50 : Rule := ⟨"人民法院", .lawful, "依法", "优化破产案件程序"⟩
theorem rule_3fa898fd068d_50 (e : Evidence) :
    review check_3fa898fd068d_50 e = .met ↔ fulfilled check_3fa898fd068d_50 e :=
  met_iff check_3fa898fd068d_50 e
example : tests check_3fa898fd068d_50 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第十二条（节选）　利用财政性资金设立的科技项目完成后，项目承担者应当按照规定提交科技报告，
行动与明示依据核对
-/
def check_71bf86719977_12 : Rule := ⟨"利用财政性资金设立的科技项目完成后，项目承担者", .reference, "按照规定", "提交科技报告"⟩
theorem rule_71bf86719977_12 (e : Evidence) :
    review check_71bf86719977_12 e = .met ↔ fulfilled check_71bf86719977_12 e :=
  met_iff check_71bf86719977_12 e
example : tests check_71bf86719977_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第四十条（节选）　雄安新区应当按照国家有关要求推广绿色建筑，
行动与明示依据核对
-/
def check_a3771ea957b4_40 : Rule := ⟨"雄安新区", .reference, "按照国家有关要求", "推广绿色建筑"⟩
theorem rule_a3771ea957b4_40 (e : Evidence) :
    review check_a3771ea957b4_40 e = .met ↔ fulfilled check_a3771ea957b4_40 e :=
  met_iff check_a3771ea957b4_40 e
example : tests check_a3771ea957b4_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第十三条（节选）　县级以上人民政府农业机械主管部门对农民和农业生产经营组织购买列入国家和本省支持的农业机械推广目录的产品，应当按照公平、公开、公正、及时、便民的原则确定补贴对象给予补贴。
行动与明示依据核对
-/
def check_f7dd40b06231_13 : Rule := ⟨"县级以上人民政府农业机械主管部门对农民和农业生产经营组织购买列入国家和本省支持的农业机械推广目录的产品，", .reference, "按照公平、公开、公正、及时、便民的原则", "确定补贴对象给予补贴"⟩
theorem rule_f7dd40b06231_13 (e : Evidence) :
    review check_f7dd40b06231_13 e = .met ↔ fulfilled check_f7dd40b06231_13 e :=
  met_iff check_f7dd40b06231_13 e
example : tests check_f7dd40b06231_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三条（节选）　用人单位应当依法建立和完善规章制度，
行动合法性核对
-/
def check_452f45bcf5e9_3 : Rule := ⟨"用人单位", .lawful, "依法", "建立和完善规章制度"⟩
theorem rule_452f45bcf5e9_3 (e : Evidence) :
    review check_452f45bcf5e9_3 e = .met ↔ fulfilled check_452f45bcf5e9_3 e :=
  met_iff check_452f45bcf5e9_3 e
example : tests check_452f45bcf5e9_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三十六条（节选）　农民工应当严格执行劳动安全生产规程，
办理程度核对
-/
def check_452f45bcf5e9_36 : Rule := ⟨"农民工", .quality, "严格", "执行劳动安全生产规程"⟩
theorem rule_452f45bcf5e9_36 (e : Evidence) :
    review check_452f45bcf5e9_36 e = .met ↔ fulfilled check_452f45bcf5e9_36 e :=
  met_iff check_452f45bcf5e9_36 e
example : tests check_452f45bcf5e9_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第二十一条（节选）　哲学社会科学工作者应当依法开展学术研究，
行动合法性核对
-/
def check_c6ceb3512dff_21 : Rule := ⟨"哲学社会科学工作者", .lawful, "依法", "开展学术研究"⟩
theorem rule_c6ceb3512dff_21 (e : Evidence) :
    review check_c6ceb3512dff_21 e = .met ↔ fulfilled check_c6ceb3512dff_21 e :=
  met_iff check_c6ceb3512dff_21 e
example : tests check_c6ceb3512dff_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第九条（节选）　省人大常委会应当认真处理代表来信，
办理程度核对
-/
def check_595d2e57a812_9 : Rule := ⟨"省人大常委会", .quality, "认真", "处理代表来信"⟩
theorem rule_595d2e57a812_9 (e : Evidence) :
    review check_595d2e57a812_9 e = .met ↔ fulfilled check_595d2e57a812_9 e :=
  met_iff check_595d2e57a812_9 e
example : tests check_595d2e57a812_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十一条（节选）　省人民代表大会常务委员会开展计划审查监督，应当充分发挥省人民代表大会代表作用，
办理程度核对
-/
def check_d0deee9a156b_11 : Rule := ⟨"省人民代表大会常务委员会开展计划审查监督，", .quality, "充分", "发挥省人民代表大会代表作用"⟩
theorem rule_d0deee9a156b_11 (e : Evidence) :
    review check_d0deee9a156b_11 e = .met ↔ fulfilled check_d0deee9a156b_11 e :=
  met_iff check_d0deee9a156b_11 e
example : tests check_d0deee9a156b_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第二十二条（节选）　本期发展规划开始的年份，省人民政府应当依法提出上一个规划期发展规划实施情况总结评估报告、本期发展规划草案，
行动合法性核对
-/
def check_d0deee9a156b_22 : Rule := ⟨"本期发展规划开始的年份，省人民政府", .lawful, "依法", "提出上一个规划期发展规划实施情况总结评估报告、本期发展规划草案"⟩
theorem rule_d0deee9a156b_22 (e : Evidence) :
    review check_d0deee9a156b_22 e = .met ↔ fulfilled check_d0deee9a156b_22 e :=
  met_iff check_d0deee9a156b_22 e
example : tests check_d0deee9a156b_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十七条（节选）　各级人民政府应当严格控制耕地转为非耕地，
办理程度核对
-/
def check_ee9f3207d4c1_17 : Rule := ⟨"各级人民政府", .quality, "严格", "控制耕地转为非耕地"⟩
theorem rule_ee9f3207d4c1_17 (e : Evidence) :
    review check_ee9f3207d4c1_17 e = .met ↔ fulfilled check_ee9f3207d4c1_17 e :=
  met_iff check_ee9f3207d4c1_17 e
example : tests check_ee9f3207d4c1_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第二十四条（节选）　尾矿库运营、管理单位应当按照规定加强尾矿库的安全管理，
行动与明示依据核对
-/
def check_81c1a6dd6b79_24 : Rule := ⟨"尾矿库运营、管理单位", .reference, "按照规定", "加强尾矿库的安全管理"⟩
theorem rule_81c1a6dd6b79_24 (e : Evidence) :
    review check_81c1a6dd6b79_24 e = .met ↔ fulfilled check_81c1a6dd6b79_24 e :=
  met_iff check_81c1a6dd6b79_24 e
example : tests check_81c1a6dd6b79_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十四条（节选）　用途变更为居住、公共管理与公共服务用地的，变更前应当按照规定进行土壤污染状况调查。
行动与明示依据核对
-/
def check_81c1a6dd6b79_54 : Rule := ⟨"用途变更为居住、公共管理与公共服务用地的，变更前", .reference, "按照规定", "进行土壤污染状况调查"⟩
theorem rule_81c1a6dd6b79_54 (e : Evidence) :
    review check_81c1a6dd6b79_54 e = .met ↔ fulfilled check_81c1a6dd6b79_54 e :=
  met_iff check_81c1a6dd6b79_54 e
example : tests check_81c1a6dd6b79_54 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第八条（节选）　县级以上人民政府制定国民经济和社会发展规划，应当充分考虑当地水资源条件，
办理程度核对
-/
def check_128de23a49b2_8 : Rule := ⟨"县级以上人民政府制定国民经济和社会发展规划，", .quality, "充分", "考虑当地水资源条件"⟩
theorem rule_128de23a49b2_8 (e : Evidence) :
    review check_128de23a49b2_8 e = .met ↔ fulfilled check_128de23a49b2_8 e :=
  met_iff check_128de23a49b2_8 e
example : tests check_128de23a49b2_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第十七条（节选）　下一级人民政府水行政主管部门应当严格执行上一级人民政府水行政主管部门下达的地下水年度用水计划。
办理程度核对
-/
def check_128de23a49b2_17 : Rule := ⟨"下一级人民政府水行政主管部门", .quality, "严格", "执行上一级人民政府水行政主管部门下达的地下水年度用水计划"⟩
theorem rule_128de23a49b2_17 (e : Evidence) :
    review check_128de23a49b2_17 e = .met ↔ fulfilled check_128de23a49b2_17 e :=
  met_iff check_128de23a49b2_17 e
example : tests check_128de23a49b2_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十一条（节选）　编制立法规划、制定立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_acb76ce5812d_11 : Rule := ⟨"编制立法规划、制定立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_acb76ce5812d_11 (e : Evidence) :
    review check_acb76ce5812d_11 e = .met ↔ fulfilled check_acb76ce5812d_11 e :=
  met_iff check_acb76ce5812d_11 e
example : tests check_acb76ce5812d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九十三条（节选）　省、设区的市、自治县人民代表大会常务委员会应当充分运用互联网、大数据、云计算、人工智能等信息技术，
办理程度核对
-/
def check_acb76ce5812d_93 : Rule := ⟨"省、设区的市、自治县人民代表大会常务委员会", .quality, "充分", "运用互联网、大数据、云计算、人工智能等信息技术"⟩
theorem rule_acb76ce5812d_93 (e : Evidence) :
    review check_acb76ce5812d_93 e = .met ↔ fulfilled check_acb76ce5812d_93 e :=
  met_iff check_acb76ce5812d_93 e
example : tests check_acb76ce5812d_93 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第二十五条（节选）　抢险救灾和国家、本省规定需要优先运输的物资，地方铁路运输企业应当优先安排运输。
行动优先性核对
-/
def check_7f664a7cd69b_25 : Rule := ⟨"抢险救灾和国家、本省规定需要优先运输的物资，地方铁路运输企业", .priority, "优先", "安排运输"⟩
theorem rule_7f664a7cd69b_25 (e : Evidence) :
    review check_7f664a7cd69b_25 e = .met ↔ fulfilled check_7f664a7cd69b_25 e :=
  met_iff check_7f664a7cd69b_25 e
example : tests check_7f664a7cd69b_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第十三条（节选）　建设工程必须按照抗震设防要求进行抗震设防。
行动与明示依据核对
-/
def check_55fbc00c655a_13 : Rule := ⟨"建设工程", .reference, "按照抗震设防要求", "进行抗震设防"⟩
theorem rule_55fbc00c655a_13 (e : Evidence) :
    review check_55fbc00c655a_13 e = .met ↔ fulfilled check_55fbc00c655a_13 e :=
  met_iff check_55fbc00c655a_13 e
example : tests check_55fbc00c655a_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十八条（节选）　设区的市、县（市）人民政府城市地下管线行业主管部门应当根据批准的城市道路和城市地下管线年度建设计划组织建设。
行动与明示依据核对
-/
def check_18369956bb4f_18 : Rule := ⟨"设区的市、县（市）人民政府城市地下管线行业主管部门", .reference, "根据批准的城市道路和城市地下管线年度建设计划", "组织建设"⟩
theorem rule_18369956bb4f_18 (e : Evidence) :
    review check_18369956bb4f_18 e = .met ↔ fulfilled check_18369956bb4f_18 e :=
  met_iff check_18369956bb4f_18 e
example : tests check_18369956bb4f_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第七条（节选）　国家机关、人民团体、企事业单位、新闻媒体等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_e8c1c5396bf2_7 : Rule := ⟨"国家机关、人民团体、企事业单位、新闻媒体等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_e8c1c5396bf2_7 (e : Evidence) :
    review check_e8c1c5396bf2_7 e = .met ↔ fulfilled check_e8c1c5396bf2_7 e :=
  met_iff check_e8c1c5396bf2_7 e
example : tests check_e8c1c5396bf2_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十六条（节选）　人民法院应当依法履行审判职责，
行动合法性核对
-/
def check_e8c1c5396bf2_16 : Rule := ⟨"人民法院", .lawful, "依法", "履行审判职责"⟩
theorem rule_e8c1c5396bf2_16 (e : Evidence) :
    review check_e8c1c5396bf2_16 e = .met ↔ fulfilled check_e8c1c5396bf2_16 e :=
  met_iff check_e8c1c5396bf2_16 e
example : tests check_e8c1c5396bf2_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十一条（节选）　法律、法规授权的具有社会公共事务管理职能的组织，应当依法参与同其职能相关的化解纠纷工作。
行动合法性核对
-/
def check_e8c1c5396bf2_21 : Rule := ⟨"法律、法规授权的具有社会公共事务管理职能的组织，", .lawful, "依法", "参与同其职能相关的化解纠纷工作"⟩
theorem rule_e8c1c5396bf2_21 (e : Evidence) :
    review check_e8c1c5396bf2_21 e = .met ↔ fulfilled check_e8c1c5396bf2_21 e :=
  met_iff check_e8c1c5396bf2_21 e
example : tests check_e8c1c5396bf2_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十条（节选）　对符合农村危房改造条件的见义勇为行为人家庭，县级人民政府及其有关部门应当优先予以安排。
行动优先性核对
-/
def check_98777e5c8912_30 : Rule := ⟨"对符合农村危房改造条件的见义勇为行为人家庭，县级人民政府及其有关部门", .priority, "优先", "予以安排"⟩
theorem rule_98777e5c8912_30 (e : Evidence) :
    review check_98777e5c8912_30 e = .met ↔ fulfilled check_98777e5c8912_30 e :=
  met_iff check_98777e5c8912_30 e
example : tests check_98777e5c8912_30 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第十条（节选）　国家机关、社会团体、企业事业单位和其他社会组织，应当依法保障妇女参与国家管理和社会事务的政治权利，
行动合法性核对
-/
def check_efb3addc320f_10 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他社会组织，", .lawful, "依法", "保障妇女参与国家管理和社会事务的政治权利"⟩
theorem rule_efb3addc320f_10 (e : Evidence) :
    review check_efb3addc320f_10 e = .met ↔ fulfilled check_efb3addc320f_10 e :=
  met_iff check_efb3addc320f_10 e
example : tests check_efb3addc320f_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第十五条（节选）　国家机关、社会团体、企事业单位和其他组织，应当依法保障妇女享有与男子平等的劳动就业、社会保障、工资福利等劳动与社会保障权益。
行动合法性核对
-/
def check_efb3addc320f_15 : Rule := ⟨"国家机关、社会团体、企事业单位和其他组织，", .lawful, "依法", "保障妇女享有与男子平等的劳动就业、社会保障、工资福利等劳动与社会保障权益"⟩
theorem rule_efb3addc320f_15 (e : Evidence) :
    review check_efb3addc320f_15 e = .met ↔ fulfilled check_efb3addc320f_15 e :=
  met_iff check_efb3addc320f_15 e
example : tests check_efb3addc320f_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第八条（节选）　工会、共青团、妇联、残联等群团组织和其他有关社会组织应当按照规定协助政府和有关部门开展学校安全工作。
行动与明示依据核对
-/
def check_e731cc5329d4_8 : Rule := ⟨"工会、共青团、妇联、残联等群团组织和其他有关社会组织", .reference, "按照规定", "协助政府和有关部门开展学校安全工作"⟩
theorem rule_e731cc5329d4_8 (e : Evidence) :
    review check_e731cc5329d4_8 e = .met ↔ fulfilled check_e731cc5329d4_8 e :=
  met_iff check_e731cc5329d4_8 e
example : tests check_e731cc5329d4_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十九条（节选）　学生在学校学习、生活期间以及在学校组织校外活动中受到人身伤害，学校未尽到国家和本省规定的教育、管理职责的，应当依法承担责任。
行动合法性核对
-/
def check_e731cc5329d4_59 : Rule := ⟨"学生在学校学习、生活期间以及在学校组织校外活动中受到人身伤害，学校未尽到国家和本省规定的教育、管理职责的，", .lawful, "依法", "承担责任"⟩
theorem rule_e731cc5329d4_59 (e : Evidence) :
    review check_e731cc5329d4_59 e = .met ↔ fulfilled check_e731cc5329d4_59 e :=
  met_iff check_e731cc5329d4_59 e
example : tests check_e731cc5329d4_59 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第四条（节选）　县级以上人民政府应当合理配置教育资源，
办理程度核对
-/
def check_f9114d1f9da8_4 : Rule := ⟨"县级以上人民政府", .quality, "合理", "配置教育资源"⟩
theorem rule_f9114d1f9da8_4 (e : Evidence) :
    review check_f9114d1f9da8_4 e = .met ↔ fulfilled check_f9114d1f9da8_4 e :=
  met_iff check_f9114d1f9da8_4 e
example : tests check_f9114d1f9da8_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，
办理程度核对
-/
def check_ba99343dfed8_20 : Rule := ⟨"有关机关、组织", .quality, "认真", "研究办理代表建议、批评和意见"⟩
theorem rule_ba99343dfed8_20 (e : Evidence) :
    review check_ba99343dfed8_20 e = .met ↔ fulfilled check_ba99343dfed8_20 e :=
  met_iff check_ba99343dfed8_20 e
example : tests check_ba99343dfed8_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十条（节选）　工会经费的使用应当依法接受国家的监督。
行动合法性核对
-/
def check_a3679e52960b_40 : Rule := ⟨"工会经费的使用", .lawful, "依法", "接受国家的监督"⟩
theorem rule_a3679e52960b_40 (e : Evidence) :
    review check_a3679e52960b_40 e = .met ↔ fulfilled check_a3679e52960b_40 e :=
  met_iff check_a3679e52960b_40 e
example : tests check_a3679e52960b_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十三条（节选）　各级人民政府及其有关部门和单位，应当优先安排符合条件的归侨租用廉租房、购买经济适用房。
行动优先性核对
-/
def check_5f2a07c0d2c5_13 : Rule := ⟨"各级人民政府及其有关部门和单位，", .priority, "优先", "安排符合条件的归侨租用廉租房、购买经济适用房"⟩
theorem rule_5f2a07c0d2c5_13 (e : Evidence) :
    review check_5f2a07c0d2c5_13 e = .met ↔ fulfilled check_5f2a07c0d2c5_13 e :=
  met_iff check_5f2a07c0d2c5_13 e
example : tests check_5f2a07c0d2c5_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第七条（节选）　从事残疾人工作的人员，应当依法履行职责，
行动合法性核对
-/
def check_cfdf99c13294_7 : Rule := ⟨"从事残疾人工作的人员，", .lawful, "依法", "履行职责"⟩
theorem rule_cfdf99c13294_7 (e : Evidence) :
    review check_cfdf99c13294_7 e = .met ↔ fulfilled check_cfdf99c13294_7 e :=
  met_iff check_cfdf99c13294_7 e
example : tests check_cfdf99c13294_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第五十七条（节选）　城市保障性住房应当优先安排符合条件的残疾人家庭，
行动优先性核对
-/
def check_cfdf99c13294_57 : Rule := ⟨"城市保障性住房", .priority, "优先", "安排符合条件的残疾人家庭"⟩
theorem rule_cfdf99c13294_57 (e : Evidence) :
    review check_cfdf99c13294_57 e = .met ↔ fulfilled check_cfdf99c13294_57 e :=
  met_iff check_cfdf99c13294_57 e
example : tests check_cfdf99c13294_57 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第九条（节选）　上级财政应当充分考虑自治县的公共服务支出成本差异，
办理程度核对
-/
def check_5756c71ddf44_9 : Rule := ⟨"上级财政", .quality, "充分", "考虑自治县的公共服务支出成本差异"⟩
theorem rule_5756c71ddf44_9 (e : Evidence) :
    review check_5756c71ddf44_9 e = .met ↔ fulfilled check_5756c71ddf44_9 e :=
  met_iff check_5756c71ddf44_9 e
example : tests check_5756c71ddf44_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第十三条（节选）　县级以上红十字会应当依法建立健全信息公开制度，
行动合法性核对
-/
def check_a338067dce67_13 : Rule := ⟨"县级以上红十字会", .lawful, "依法", "建立健全信息公开制度"⟩
theorem rule_a338067dce67_13 (e : Evidence) :
    review check_a338067dce67_13 e = .met ↔ fulfilled check_a338067dce67_13 e :=
  met_iff check_a338067dce67_13 e
example : tests check_a338067dce67_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第二十条（节选）　报刊、广播、电视和网络等新闻媒体应当主动宣传红十字会人道救助、募捐等公益活动。
办理程度核对
-/
def check_a338067dce67_20 : Rule := ⟨"报刊、广播、电视和网络等新闻媒体", .quality, "主动", "宣传红十字会人道救助、募捐等公益活动"⟩
theorem rule_a338067dce67_20 (e : Evidence) :
    review check_a338067dce67_20 e = .met ↔ fulfilled check_a338067dce67_20 e :=
  met_iff check_a338067dce67_20 e
example : tests check_a338067dce67_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四十四条（节选）　各级法学会应当积极参与平安建设工作，
办理程度核对
-/
def check_64f30e7d3c81_44 : Rule := ⟨"各级法学会", .quality, "积极", "参与平安建设工作"⟩
theorem rule_64f30e7d3c81_44 (e : Evidence) :
    review check_64f30e7d3c81_44 e = .met ↔ fulfilled check_64f30e7d3c81_44 e :=
  met_iff check_64f30e7d3c81_44 e
example : tests check_64f30e7d3c81_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十七条（节选）　律师应当严格遵守法庭礼仪，
办理程度核对
-/
def check_bc4e25ffa328_37 : Rule := ⟨"律师", .quality, "严格", "遵守法庭礼仪"⟩
theorem rule_bc4e25ffa328_37 (e : Evidence) :
    review check_bc4e25ffa328_37 e = .met ↔ fulfilled check_bc4e25ffa328_37 e :=
  met_iff check_bc4e25ffa328_37 e
example : tests check_bc4e25ffa328_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三条（节选）　发展旅游业应当合理利用、有效保护旅游资源，
办理程度核对
-/
def check_a2d6edecef1c_3 : Rule := ⟨"发展旅游业", .quality, "合理", "利用、有效保护旅游资源"⟩
theorem rule_a2d6edecef1c_3 (e : Evidence) :
    review check_a2d6edecef1c_3 e = .met ↔ fulfilled check_a2d6edecef1c_3 e :=
  met_iff check_a2d6edecef1c_3 e
example : tests check_a2d6edecef1c_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十七条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当依法开展档案统计工作，
行动合法性核对
-/
def check_eba6ccc7c2d7_27 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .lawful, "依法", "开展档案统计工作"⟩
theorem rule_eba6ccc7c2d7_27 (e : Evidence) :
    review check_eba6ccc7c2d7_27 e = .met ↔ fulfilled check_eba6ccc7c2d7_27 e :=
  met_iff check_eba6ccc7c2d7_27 e
example : tests check_eba6ccc7c2d7_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十九条（节选）　档案馆提供社会利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_eba6ccc7c2d7_39 : Rule := ⟨"档案馆提供社会利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_eba6ccc7c2d7_39 (e : Evidence) :
    review check_eba6ccc7c2d7_39 e = .met ↔ fulfilled check_eba6ccc7c2d7_39 e :=
  met_iff check_eba6ccc7c2d7_39 e
example : tests check_eba6ccc7c2d7_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十三条（节选）　村应当逐步配备负责母婴保健工作的乡村医生，
办理程度核对
-/
def check_78aeaaba71f9_33 : Rule := ⟨"村", .quality, "逐步", "配备负责母婴保健工作的乡村医生"⟩
theorem rule_78aeaaba71f9_33 (e : Evidence) :
    review check_78aeaaba71f9_33 e = .met ↔ fulfilled check_78aeaaba71f9_33 e :=
  met_iff check_78aeaaba71f9_33 e
example : tests check_78aeaaba71f9_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十六条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，
办理程度核对
-/
def check_78aeaaba71f9_36 : Rule := ⟨"从事母婴保健工作的人员", .quality, "严格", "遵守职业道德"⟩
theorem rule_78aeaaba71f9_36 (e : Evidence) :
    review check_78aeaaba71f9_36 e = .met ↔ fulfilled check_78aeaaba71f9_36 e :=
  met_iff check_78aeaaba71f9_36 e
example : tests check_78aeaaba71f9_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十条（节选）　各级人民政府及有关部门制定市场准入和退出、产业发展、招商引资、政府采购、招标投标、资质标准、监督管理等涉及经营主体生产经营活动的政策措施，应当依法开展公平竞争审查，
行动合法性核对
-/
def check_f6a8a87281b7_10 : Rule := ⟨"各级人民政府及有关部门制定市场准入和退出、产业发展、招商引资、政府采购、招标投标、资质标准、监督管理等涉及经营主体生产经营活动的政策措施，", .lawful, "依法", "开展公平竞争审查"⟩
theorem rule_f6a8a87281b7_10 (e : Evidence) :
    review check_f6a8a87281b7_10 e = .met ↔ fulfilled check_f6a8a87281b7_10 e :=
  met_iff check_f6a8a87281b7_10 e
example : tests check_f6a8a87281b7_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十条（节选）　气候资源保护和开发利用应当充分利用气象主管机构所属台站现有的探测资料，
办理程度核对
-/
def check_bae668b900a5_10 : Rule := ⟨"气候资源保护和开发利用", .quality, "充分", "利用气象主管机构所属台站现有的探测资料"⟩
theorem rule_bae668b900a5_10 (e : Evidence) :
    review check_bae668b900a5_10 e = .met ↔ fulfilled check_bae668b900a5_10 e :=
  met_iff check_bae668b900a5_10 e
example : tests check_bae668b900a5_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十二条（节选）　消费者应当按照法律、法规的规定行使权利，
行动与明示依据核对
-/
def check_e832468b6ebf_12 : Rule := ⟨"消费者", .reference, "按照法律、法规的规定", "行使权利"⟩
theorem rule_e832468b6ebf_12 (e : Evidence) :
    review check_e832468b6ebf_12 e = .met ↔ fulfilled check_e832468b6ebf_12 e :=
  met_iff check_e832468b6ebf_12 e
example : tests check_e832468b6ebf_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第四十九条（节选）　人民法院应当积极参与构建多元化纠纷解决机制，
办理程度核对
-/
def check_e832468b6ebf_49 : Rule := ⟨"人民法院", .quality, "积极", "参与构建多元化纠纷解决机制"⟩
theorem rule_e832468b6ebf_49 (e : Evidence) :
    review check_e832468b6ebf_49 e = .met ↔ fulfilled check_e832468b6ebf_49 e :=
  met_iff check_e832468b6ebf_49 e
example : tests check_e832468b6ebf_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十条（节选）　港口建设项目应当依法进行环境影响评价。
行动合法性核对
-/
def check_abfd3a490c9c_10 : Rule := ⟨"港口建设项目", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_abfd3a490c9c_10 (e : Evidence) :
    review check_abfd3a490c9c_10 e = .met ↔ fulfilled check_abfd3a490c9c_10 e :=
  met_iff check_abfd3a490c9c_10 e
example : tests check_abfd3a490c9c_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第二十八条（节选）　港口经营人在污染物排放符合法定要求的基础上，进一步减少污染物排放的，港口所在地县级以上人民政府应当依法采取财政、税收、价格、政府采购等方面的政策和措施予以鼓励和支持。
行动合法性核对
-/
def check_abfd3a490c9c_28 : Rule := ⟨"港口经营人在污染物排放符合法定要求的基础上，进一步减少污染物排放的，港口所在地县级以上人民政府", .lawful, "依法", "采取财政、税收、价格、政府采购等方面的政策和措施予以鼓励和支持"⟩
theorem rule_abfd3a490c9c_28 (e : Evidence) :
    review check_abfd3a490c9c_28 e = .met ↔ fulfilled check_abfd3a490c9c_28 e :=
  met_iff check_abfd3a490c9c_28 e
example : tests check_abfd3a490c9c_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第二十二条（节选）　河流、湖泊范围内的湿地应当严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，
办理程度核对
-/
def check_a1e3bca57542_22 : Rule := ⟨"河流、湖泊范围内的湿地", .quality, "严格", "控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动"⟩
theorem rule_a1e3bca57542_22 (e : Evidence) :
    review check_a1e3bca57542_22 e = .met ↔ fulfilled check_a1e3bca57542_22 e :=
  met_iff check_a1e3bca57542_22 e
example : tests check_a1e3bca57542_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第七条（节选）　县级以上红十字会应当依法参与、推动献血宣传动员、组织招募和表彰奖励等工作。
行动合法性核对
-/
def check_f605177db084_7 : Rule := ⟨"县级以上红十字会", .lawful, "依法", "参与、推动献血宣传动员、组织招募和表彰奖励等工作"⟩
theorem rule_f605177db084_7 (e : Evidence) :
    review check_f605177db084_7 e = .met ↔ fulfilled check_f605177db084_7 e :=
  met_iff check_f605177db084_7 e
example : tests check_f605177db084_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第十七条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门，应当按照规定将企业事业单位和其他生产经营者、环境服务机构的环境违法信息记入信用档案，
行动与明示依据核对
-/
def check_11bc839b1335_17 : Rule := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", .reference, "按照规定", "将企业事业单位和其他生产经营者、环境服务机构的环境违法信息记入信用档案"⟩
theorem rule_11bc839b1335_17 (e : Evidence) :
    review check_11bc839b1335_17 e = .met ↔ fulfilled check_11bc839b1335_17 e :=
  met_iff check_11bc839b1335_17 e
example : tests check_11bc839b1335_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十四条（节选）　普及科学技术是全社会的共同责任，社会各界都应当积极参与和支持，
办理程度核对
-/
def check_a84fe293e96d_14 : Rule := ⟨"普及科学技术是全社会的共同责任，社会各界都", .quality, "积极", "参与和支持"⟩
theorem rule_a84fe293e96d_14 (e : Evidence) :
    review check_a84fe293e96d_14 e = .met ↔ fulfilled check_a84fe293e96d_14 e :=
  met_iff check_a84fe293e96d_14 e
example : tests check_a84fe293e96d_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十五条（节选）　终身教育培训机构收取培训费用应当严格执行国家和本省的规定。
办理程度核对
-/
def check_1b439d67e303_25 : Rule := ⟨"终身教育培训机构收取培训费用", .quality, "严格", "执行国家和本省的规定"⟩
theorem rule_1b439d67e303_25 (e : Evidence) :
    review check_1b439d67e303_25 e = .met ↔ fulfilled check_1b439d67e303_25 e :=
  met_iff check_1b439d67e303_25 e
example : tests check_1b439d67e303_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处以及县级以上人民政府绿化委员会直接组织的义务植树单位应当按照义务植树通知书的要求组织实施义务植树。
行动与明示依据核对
-/
def check_9227b2ae6c0c_37 : Rule := ⟨"乡镇人民政府、街道办事处以及县级以上人民政府绿化委员会直接组织的义务植树单位", .reference, "按照义务植树通知书的要求", "组织实施义务植树"⟩
theorem rule_9227b2ae6c0c_37 (e : Evidence) :
    review check_9227b2ae6c0c_37 e = .met ↔ fulfilled check_9227b2ae6c0c_37 e :=
  met_iff check_9227b2ae6c0c_37 e
example : tests check_9227b2ae6c0c_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第三十五条（节选）　已建成的园区，应当逐步开展以节水为重点内容的绿色高质量转型升级和循环化改造，
办理程度核对
-/
def check_353a25516855_35 : Rule := ⟨"已建成的园区，", .quality, "逐步", "开展以节水为重点内容的绿色高质量转型升级和循环化改造"⟩
theorem rule_353a25516855_35 (e : Evidence) :
    review check_353a25516855_35 e = .met ↔ fulfilled check_353a25516855_35 e :=
  met_iff check_353a25516855_35 e
example : tests check_353a25516855_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第八条（节选）　制造、修理、安装、改装、销售、进出口以及使用计量器具的单位和个人，必须依法保证计量器具的准确可靠。
行动合法性核对
-/
def check_e319d6a5d829_8 : Rule := ⟨"制造、修理、安装、改装、销售、进出口以及使用计量器具的单位和个人，", .lawful, "依法", "保证计量器具的准确可靠"⟩
theorem rule_e319d6a5d829_8 (e : Evidence) :
    review check_e319d6a5d829_8 e = .met ↔ fulfilled check_e319d6a5d829_8 e :=
  met_iff check_e319d6a5d829_8 e
example : tests check_e319d6a5d829_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十四条（节选）　实行政府定价和政府指导价的应当按照核定标准收取费用，
行动与明示依据核对
-/
def check_58bf283e4050_14 : Rule := ⟨"实行政府定价和政府指导价的", .reference, "按照核定标准", "收取费用"⟩
theorem rule_58bf283e4050_14 (e : Evidence) :
    review check_58bf283e4050_14 e = .met ↔ fulfilled check_58bf283e4050_14 e :=
  met_iff check_58bf283e4050_14 e
example : tests check_58bf283e4050_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十九条（节选）　参观游览区应当科学确定长城旅游容量指标，
办理程度核对
-/
def check_ef59704e481b_39 : Rule := ⟨"参观游览区", .quality, "科学", "确定长城旅游容量指标"⟩
theorem rule_ef59704e481b_39 (e : Evidence) :
    review check_ef59704e481b_39 e = .met ↔ fulfilled check_ef59704e481b_39 e :=
  met_iff check_ef59704e481b_39 e
example : tests check_ef59704e481b_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十三条（节选）　受威胁区域的乡镇人民政府、街道办事处、村民委员会、居民委员会应当严格执行上级防汛指挥机构转移命令，
办理程度核对
-/
def check_959df57371de_23 : Rule := ⟨"受威胁区域的乡镇人民政府、街道办事处、村民委员会、居民委员会", .quality, "严格", "执行上级防汛指挥机构转移命令"⟩
theorem rule_959df57371de_23 (e : Evidence) :
    review check_959df57371de_23 e = .met ↔ fulfilled check_959df57371de_23 e :=
  met_iff check_959df57371de_23 e
example : tests check_959df57371de_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十二条（节选）　居民委员会、村民委员会、学校应当按照规定建立留守未成年人、困境未成年人的信息档案，
行动与明示依据核对
-/
def check_b7359f663cf3_32 : Rule := ⟨"居民委员会、村民委员会、学校", .reference, "按照规定", "建立留守未成年人、困境未成年人的信息档案"⟩
theorem rule_b7359f663cf3_32 (e : Evidence) :
    review check_b7359f663cf3_32 e = .met ↔ fulfilled check_b7359f663cf3_32 e :=
  met_iff check_b7359f663cf3_32 e
example : tests check_b7359f663cf3_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十九条（节选）　风景名胜区内交通、服务等项目应当依法采取公开招标的方式确定经营者。
行动合法性核对
-/
def check_f177ee929501_29 : Rule := ⟨"风景名胜区内交通、服务等项目", .lawful, "依法", "采取公开招标的方式确定经营者"⟩
theorem rule_f177ee929501_29 (e : Evidence) :
    review check_f177ee929501_29 e = .met ↔ fulfilled check_f177ee929501_29 e :=
  met_iff check_f177ee929501_29 e
example : tests check_f177ee929501_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十九条（节选）　雄安新区应当全面实施乡村振兴战略，
办理程度核对
-/
def check_c3cbbfd622d8_19 : Rule := ⟨"雄安新区", .quality, "全面", "实施乡村振兴战略"⟩
theorem rule_c3cbbfd622d8_19 (e : Evidence) :
    review check_c3cbbfd622d8_19 e = .met ↔ fulfilled check_c3cbbfd622d8_19 e :=
  met_iff check_c3cbbfd622d8_19 e
example : tests check_c3cbbfd622d8_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十五条（节选）　雄安新区应当合理安排产业空间布局，
办理程度核对
-/
def check_c3cbbfd622d8_25 : Rule := ⟨"雄安新区", .quality, "合理", "安排产业空间布局"⟩
theorem rule_c3cbbfd622d8_25 (e : Evidence) :
    review check_c3cbbfd622d8_25 e = .met ↔ fulfilled check_c3cbbfd622d8_25 e :=
  met_iff check_c3cbbfd622d8_25 e
example : tests check_c3cbbfd622d8_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十六条（节选）　雄安新区应当积极建立产业协同创新共同体、科技创新智库，
办理程度核对
-/
def check_c3cbbfd622d8_26 : Rule := ⟨"雄安新区", .quality, "积极", "建立产业协同创新共同体、科技创新智库"⟩
theorem rule_c3cbbfd622d8_26 (e : Evidence) :
    review check_c3cbbfd622d8_26 e = .met ↔ fulfilled check_c3cbbfd622d8_26 e :=
  met_iff check_c3cbbfd622d8_26 e
example : tests check_c3cbbfd622d8_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十一条（节选）　雄安新区应当依法建立健全程序规范、补偿合理、保障多元的土地征收制度，
行动合法性核对
-/
def check_c3cbbfd622d8_31 : Rule := ⟨"雄安新区", .lawful, "依法", "建立健全程序规范、补偿合理、保障多元的土地征收制度"⟩
theorem rule_c3cbbfd622d8_31 (e : Evidence) :
    review check_c3cbbfd622d8_31 e = .met ↔ fulfilled check_c3cbbfd622d8_31 e :=
  met_iff check_c3cbbfd622d8_31 e
example : tests check_c3cbbfd622d8_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第十九条（节选）　省人民政府生态环境、水行政主管部门应当科学设置白洋淀流域监测点位和考核断面，
办理程度核对
-/
def check_907bf1a50a3d_19 : Rule := ⟨"省人民政府生态环境、水行政主管部门", .quality, "科学", "设置白洋淀流域监测点位和考核断面"⟩
theorem rule_907bf1a50a3d_19 (e : Evidence) :
    review check_907bf1a50a3d_19 e = .met ↔ fulfilled check_907bf1a50a3d_19 e :=
  met_iff check_907bf1a50a3d_19 e
example : tests check_907bf1a50a3d_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第二十三条（节选）　排放水污染物的企业事业单位和其他生产经营者，应当严格执行水污染物排放标准和重点污染物排放总量控制指标。
办理程度核对
-/
def check_907bf1a50a3d_23 : Rule := ⟨"排放水污染物的企业事业单位和其他生产经营者，", .quality, "严格", "执行水污染物排放标准和重点污染物排放总量控制指标"⟩
theorem rule_907bf1a50a3d_23 (e : Evidence) :
    review check_907bf1a50a3d_23 e = .met ↔ fulfilled check_907bf1a50a3d_23 e :=
  met_iff check_907bf1a50a3d_23 e
example : tests check_907bf1a50a3d_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第二十七条（节选）　白洋淀流域县级以上人民政府应当全面建设城镇雨水收集和调蓄设施，
办理程度核对
-/
def check_907bf1a50a3d_27 : Rule := ⟨"白洋淀流域县级以上人民政府", .quality, "全面", "建设城镇雨水收集和调蓄设施"⟩
theorem rule_907bf1a50a3d_27 (e : Evidence) :
    review check_907bf1a50a3d_27 e = .met ↔ fulfilled check_907bf1a50a3d_27 e :=
  met_iff check_907bf1a50a3d_27 e
example : tests check_907bf1a50a3d_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第七十五条（节选）　白洋淀流域县级以上人民政府应当依法开展领导干部自然资源资产离任（任中）审计，
行动合法性核对
-/
def check_907bf1a50a3d_75 : Rule := ⟨"白洋淀流域县级以上人民政府", .lawful, "依法", "开展领导干部自然资源资产离任（任中）审计"⟩
theorem rule_907bf1a50a3d_75 (e : Evidence) :
    review check_907bf1a50a3d_75 e = .met ↔ fulfilled check_907bf1a50a3d_75 e :=
  met_iff check_907bf1a50a3d_75 e
example : tests check_907bf1a50a3d_75 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第十条（节选）　衡水市、自然保护区内县级人民政府及其有关部门编制有关开发利用规划，应当充分考虑衡水湖自然资源保护和生态环境治理的需要，
办理程度核对
-/
def check_98953e5f8e97_10 : Rule := ⟨"衡水市、自然保护区内县级人民政府及其有关部门编制有关开发利用规划，", .quality, "充分", "考虑衡水湖自然资源保护和生态环境治理的需要"⟩
theorem rule_98953e5f8e97_10 (e : Evidence) :
    review check_98953e5f8e97_10 e = .met ↔ fulfilled check_98953e5f8e97_10 e :=
  met_iff check_98953e5f8e97_10 e
example : tests check_98953e5f8e97_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第十九条（节选）　对已有的取水井，应当逐步予以关停。
办理程度核对
-/
def check_98953e5f8e97_19 : Rule := ⟨"对已有的取水井，", .quality, "逐步", "予以关停"⟩
theorem rule_98953e5f8e97_19 (e : Evidence) :
    review check_98953e5f8e97_19 e = .met ↔ fulfilled check_98953e5f8e97_19 e :=
  met_iff check_98953e5f8e97_19 e
example : tests check_98953e5f8e97_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四十一条（节选）　入湖河道各级河长应当依法履行职责，
行动合法性核对
-/
def check_98953e5f8e97_41 : Rule := ⟨"入湖河道各级河长", .lawful, "依法", "履行职责"⟩
theorem rule_98953e5f8e97_41 (e : Evidence) :
    review check_98953e5f8e97_41 e = .met ↔ fulfilled check_98953e5f8e97_41 e :=
  met_iff check_98953e5f8e97_41 e
example : tests check_98953e5f8e97_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
