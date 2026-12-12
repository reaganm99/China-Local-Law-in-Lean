import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十八条（节选）　市人民政府有关部门起草的地方性法规草案中的执法主体、职责划分、经费保障等重要内容存在较大分歧意见的，市人民政府应当在提请审议前做好协调工作，并作出明确规定。
条件下的两项义务
-/
def check_ad4a4313dbf9_18 : Branch := ⟨.dd, "市人民政府有关部门起草的地方性法规草案中的执法主体、职责划分、经费保障等重要内容存在较大分歧意见的", "市人民政府", "在提请审议前做好协调工作", "作出明确规定"⟩
theorem rule_ad4a4313dbf9_18 (e) :
    evaluate check_ad4a4313dbf9_18 e = .opposed ↔ Violated check_ad4a4313dbf9_18 e :=
  conflict_iff _ _
example : tests check_ad4a4313dbf9_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第三十六条（节选）　超出三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_758078a36296_36 : Branch := ⟨.d, "超出三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_758078a36296_36 (e) :
    evaluate check_758078a36296_36 e = .opposed ↔ Violated check_758078a36296_36 e :=
  conflict_iff _ _
example : tests check_758078a36296_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十七条（节选）　确有必要关闭、拆除的，应当经所在地的市、县（区）级人民政府市容和环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_758078a36296_47 : Branch := ⟨.dd, "确有必要关闭、拆除的", "", "经所在地的市、县（区）级人民政府市容和环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_758078a36296_47 (e) :
    evaluate check_758078a36296_47 e = .opposed ↔ Violated check_758078a36296_47 e :=
  conflict_iff _ _
example : tests check_758078a36296_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第五十条（节选）　有关单位和个人应当支持配合监督检查并提供工作方便，不得妨碍与阻挠监督检查人员依法执行职务。
义务与禁止
-/
def check_758078a36296_50 : Branch := ⟨.db, "", "有关单位和个人", "支持配合监督检查并提供工作方便", "妨碍与阻挠监督检查人员依法执行职务"⟩
theorem rule_758078a36296_50 (e) :
    evaluate check_758078a36296_50 e = .opposed ↔ Violated check_758078a36296_50 e :=
  conflict_iff _ _
example : tests check_758078a36296_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第五十一条（节选）　市容和环境卫生监督检查人员执行职务时，应当按照规定着装、佩戴标志、出示执法证件、遵守执法程序，做到公正、公开、文明执法。
分句条件义务
-/
def check_758078a36296_51 : Branch := ⟨.d, "市容和环境卫生监督检查人员执行职务时", "", "按照规定着装、佩戴标志、出示执法证件、遵守执法程序，做到公正、公开、文明执法", ""⟩
theorem rule_758078a36296_51 (e) :
    evaluate check_758078a36296_51 e = .opposed ↔ Violated check_758078a36296_51 e :=
  conflict_iff _ _
example : tests check_758078a36296_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十三条（节选）　以那曲冬虫夏草品牌包装销售的，应当在包装显著位置加贴那曲冬虫夏草专用标识；
分句条件义务
-/
def check_5972f075a288_23 : Branch := ⟨.d, "以那曲冬虫夏草品牌包装销售的", "", "在包装显著位置加贴那曲冬虫夏草专用标识", ""⟩
theorem rule_5972f075a288_23 (e) :
    evaluate check_5972f075a288_23 e = .opposed ↔ Violated check_5972f075a288_23 e :=
  conflict_iff _ _
example : tests check_5972f075a288_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十二条（节选）　有关人民政府在拟定划定方案时，应当通过论证会、听证会等方式广泛听取有关部门、利害关系人和社会公众的意见，并将拟定的划定方案向社会公示。
条件下的两项义务
-/
def check_fad54f77c27e_12 : Branch := ⟨.dd, "有关人民政府在拟定划定方案时", "", "通过论证会、听证会等方式广泛听取有关部门、利害关系人和社会公众的意见", "将拟定的划定方案向社会公示"⟩
theorem rule_fad54f77c27e_12 (e) :
    evaluate check_fad54f77c27e_12 e = .opposed ↔ Violated check_fad54f77c27e_12 e :=
  conflict_iff _ _
example : tests check_fad54f77c27e_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十四条（节选）　既有道路未设置相关设施的，应当限期安装防撞护栏、事故导流槽和应急池等设施，并定期巡查维护。
条件下的两项义务
-/
def check_fad54f77c27e_14 : Branch := ⟨.dd, "既有道路未设置相关设施的", "", "限期安装防撞护栏、事故导流槽和应急池等设施", "定期巡查维护"⟩
theorem rule_fad54f77c27e_14 (e) :
    evaluate check_fad54f77c27e_14 e = .opposed ↔ Violated check_fad54f77c27e_14 e :=
  conflict_iff _ _
example : tests check_fad54f77c27e_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十三条（节选）　因饮用水水源地保护给单位和个人造成损失的，应当依法给予补偿，补偿程序、标准和方式由市人民政府规定。
分句条件义务
-/
def check_fad54f77c27e_23 : Branch := ⟨.d, "因饮用水水源地保护给单位和个人造成损失的", "", "依法给予补偿，补偿程序、标准和方式由市人民政府规定", ""⟩
theorem rule_fad54f77c27e_23 (e) :
    evaluate check_fad54f77c27e_23 e = .opposed ↔ Violated check_fad54f77c27e_23 e :=
  conflict_iff _ _
example : tests check_fad54f77c27e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十九条（节选）　供水主管部门接到报告后，应当及时处置并通报生态环境、卫生健康、水行政等有关部门。
分句条件义务
-/
def check_fad54f77c27e_29 : Branch := ⟨.d, "供水主管部门接到报告后", "", "及时处置并通报生态环境、卫生健康、水行政等有关部门", ""⟩
theorem rule_fad54f77c27e_29 (e) :
    evaluate check_fad54f77c27e_29 e = .opposed ↔ Violated check_fad54f77c27e_29 e :=
  conflict_iff _ _
example : tests check_fad54f77c27e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
