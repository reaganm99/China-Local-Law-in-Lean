import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第四条（节选）　常务委员会负责人事任免工作的机构承办国家机关工作人员任免的具体工作。
地方办理机关、事项与适用对象
-/
-- 承办机构与具体办理事项的对应。第一项取「常务委员会负责人事任免工作的机构」这类主体或条件，第二项取「国家机关工作人员任免」这类对应事项。
def listedPair_ed6cacded8fd_4 (scope item : String) : Bool :=
  (["常务委员会负责人事任免工作的机构"] : List String).contains scope && (["国家机关工作人员任免"] : List String).contains item
theorem rule_ed6cacded8fd_4 (s i : String) :
    listedPair_ed6cacded8fd_4 s i = true ↔ s ∈ (["常务委员会负责人事任免工作的机构"] : List String) ∧ i ∈ (["国家机关工作人员任免"] : List String) := by
  simp only [listedPair_ed6cacded8fd_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ed6cacded8fd_4 "常务委员会负责人事任免工作的机构" "国家机关工作人员任免" = true := by decide
example : listedPair_ed6cacded8fd_4 "常务委员会负责人事任免工作的机构" "国家机关工作人员任免" = true := by decide
example : listedPair_ed6cacded8fd_4 "常务委员会负责人事任免工作的机构" "未列事项" = false := by decide
example : listedPair_ed6cacded8fd_4 "未列对象" "国家机关工作人员任免" = false := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十七条（节选）　常务委员会会议的议事记录，由常务委员会办公厅归档备查。
地方办理机关、事项与适用对象
-/
-- 核对归档备查责任主体。第一项取「常务委员会会议的议事记录」这类主体或条件，第二项取「常务委员会办公厅」这类对应事项。
def listedPair_f3694bfb8133_17 (scope item : String) : Bool :=
  (["常务委员会会议的议事记录"] : List String).contains scope && (["常务委员会办公厅"] : List String).contains item
theorem rule_f3694bfb8133_17 (s i : String) :
    listedPair_f3694bfb8133_17 s i = true ↔ s ∈ (["常务委员会会议的议事记录"] : List String) ∧ i ∈ (["常务委员会办公厅"] : List String) := by
  simp only [listedPair_f3694bfb8133_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f3694bfb8133_17 "常务委员会会议的议事记录" "常务委员会办公厅" = true := by decide
example : listedPair_f3694bfb8133_17 "常务委员会会议的议事记录" "常务委员会办公厅" = true := by decide
example : listedPair_f3694bfb8133_17 "常务委员会会议的议事记录" "未列事项" = false := by decide
example : listedPair_f3694bfb8133_17 "未列对象" "常务委员会办公厅" = false := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第四条（节选）　企业实行民主管理的基本形式是职工代表大会，其他形式包括企（厂）务公开、职工董事职工监事以及民主恳谈会、劳资协商会等。
地方办理机关、事项与适用对象
-/
-- 限基本形式，不把其他形式认作本项基本形式。第一项取「企业实行民主管理」这类主体或条件，第二项取「职工代表大会」这类对应事项。
def listedPair_0137303619b7_4 (scope item : String) : Bool :=
  (["企业实行民主管理"] : List String).contains scope && (["职工代表大会"] : List String).contains item
theorem rule_0137303619b7_4 (s i : String) :
    listedPair_0137303619b7_4 s i = true ↔ s ∈ (["企业实行民主管理"] : List String) ∧ i ∈ (["职工代表大会"] : List String) := by
  simp only [listedPair_0137303619b7_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0137303619b7_4 "企业实行民主管理" "职工代表大会" = true := by decide
example : listedPair_0137303619b7_4 "企业实行民主管理" "职工代表大会" = true := by decide
example : listedPair_0137303619b7_4 "企业实行民主管理" "未列事项" = false := by decide
example : listedPair_0137303619b7_4 "未列对象" "职工代表大会" = false := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第十九条（节选）　居家社区养老服务主要包括以下内容：为老年人提供生活照料、餐饮配送、保洁、助浴、辅助出行等家政服务；
地方办理机关、事项与适用对象
-/
-- 居家社区养老首项家政服务的对象与类别。第一项取「老年人」这类主体或条件，第二项取「生活照料」这类对应事项。
def listedPair_12d8829bab6e_19 (scope item : String) : Bool :=
  (["老年人"] : List String).contains scope && (["生活照料", "餐饮配送", "保洁", "助浴", "辅助出行"] : List String).contains item
theorem rule_12d8829bab6e_19 (s i : String) :
    listedPair_12d8829bab6e_19 s i = true ↔ s ∈ (["老年人"] : List String) ∧ i ∈ (["生活照料", "餐饮配送", "保洁", "助浴", "辅助出行"] : List String) := by
  simp only [listedPair_12d8829bab6e_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_12d8829bab6e_19 "老年人" "生活照料" = true := by decide
example : listedPair_12d8829bab6e_19 "老年人" "辅助出行" = true := by decide
example : listedPair_12d8829bab6e_19 "老年人" "未列事项" = false := by decide
example : listedPair_12d8829bab6e_19 "未列对象" "辅助出行" = false := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十九条（节选）　票箱由主持选举的人员和监票、计票人妥为保管。
地方办理机关、事项与适用对象
-/
-- 核对依法保管票箱的人员类别，监票指监票人。第一项取「主持选举的人员」这类主体或条件，第二项取「票箱」这类对应事项。
def listedPair_8cc259167bfe_39 (scope item : String) : Bool :=
  (["主持选举的人员", "监票", "计票人"] : List String).contains scope && (["票箱"] : List String).contains item
theorem rule_8cc259167bfe_39 (s i : String) :
    listedPair_8cc259167bfe_39 s i = true ↔ s ∈ (["主持选举的人员", "监票", "计票人"] : List String) ∧ i ∈ (["票箱"] : List String) := by
  simp only [listedPair_8cc259167bfe_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8cc259167bfe_39 "主持选举的人员" "票箱" = true := by decide
example : listedPair_8cc259167bfe_39 "计票人" "票箱" = true := by decide
example : listedPair_8cc259167bfe_39 "主持选举的人员" "未列事项" = false := by decide
example : listedPair_8cc259167bfe_39 "未列对象" "票箱" = false := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第六十五条（节选）　危险废物、医疗废物、工业废物、建筑垃圾、绿化作业垃圾、农业生产废物的收集、运输和处置按照相关规定执行。
地方办理机关、事项与适用对象
-/
-- 仅核按相关规定执行的活动范围。第一项取「危险废物」这类主体或条件，第二项取「收集」这类对应事项。
def listedPair_8b9a2175b1ed_65 (scope item : String) : Bool :=
  (["危险废物", "医疗废物", "工业废物", "建筑垃圾", "绿化作业垃圾", "农业生产废物"] : List String).contains scope && (["收集", "运输", "处置"] : List String).contains item
theorem rule_8b9a2175b1ed_65 (s i : String) :
    listedPair_8b9a2175b1ed_65 s i = true ↔ s ∈ (["危险废物", "医疗废物", "工业废物", "建筑垃圾", "绿化作业垃圾", "农业生产废物"] : List String) ∧ i ∈ (["收集", "运输", "处置"] : List String) := by
  simp only [listedPair_8b9a2175b1ed_65, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8b9a2175b1ed_65 "危险废物" "收集" = true := by decide
example : listedPair_8b9a2175b1ed_65 "农业生产废物" "处置" = true := by decide
example : listedPair_8b9a2175b1ed_65 "危险废物" "未列事项" = false := by decide
example : listedPair_8b9a2175b1ed_65 "未列对象" "处置" = false := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第六条（节选）　本省加强与北京市、天津市以及周边地区在气象探测领域的沟通协作，优化气象探测站网布局，促进跨地区、跨部门气象数据共享，加强数据安全协同监管，强化气象灾害、大气污染等预警响应联动，提升区域防灾减灾救灾的气象服务保障能力。
地方办理机关、事项与适用对象
-/
-- 限本省加强沟通协作的地区与事项。第一项取「北京市」这类主体或条件，第二项取「气象探测」这类对应事项。
def listedPair_e597296f2b7a_6 (scope item : String) : Bool :=
  (["北京市", "天津市", "周边地区"] : List String).contains scope && (["气象探测"] : List String).contains item
theorem rule_e597296f2b7a_6 (s i : String) :
    listedPair_e597296f2b7a_6 s i = true ↔ s ∈ (["北京市", "天津市", "周边地区"] : List String) ∧ i ∈ (["气象探测"] : List String) := by
  simp only [listedPair_e597296f2b7a_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e597296f2b7a_6 "北京市" "气象探测" = true := by decide
example : listedPair_e597296f2b7a_6 "周边地区" "气象探测" = true := by decide
example : listedPair_e597296f2b7a_6 "北京市" "未列事项" = false := by decide
example : listedPair_e597296f2b7a_6 "未列对象" "气象探测" = false := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第三十九条（节选）　违反本条例第十四条第（一）、第（二）项规定的，责令其纠正违法行为，恢复原状。
地方办理机关、事项与适用对象
-/
-- 以第十四条列明两项的违反事实为前提，核对应责令的两项内容。第一项取「第（一）」这类主体或条件，第二项取「纠正违法行为」这类对应事项。
def listedPair_7c2b09fcee1e_39 (scope item : String) : Bool :=
  (["第（一）", "第（二）"] : List String).contains scope && (["纠正违法行为", "恢复原状"] : List String).contains item
theorem rule_7c2b09fcee1e_39 (s i : String) :
    listedPair_7c2b09fcee1e_39 s i = true ↔ s ∈ (["第（一）", "第（二）"] : List String) ∧ i ∈ (["纠正违法行为", "恢复原状"] : List String) := by
  simp only [listedPair_7c2b09fcee1e_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7c2b09fcee1e_39 "第（一）" "纠正违法行为" = true := by decide
example : listedPair_7c2b09fcee1e_39 "第（二）" "恢复原状" = true := by decide
example : listedPair_7c2b09fcee1e_39 "第（一）" "未列事项" = false := by decide
example : listedPair_7c2b09fcee1e_39 "未列对象" "恢复原状" = false := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第三十三条（节选）　价格认定复核中人员指派、实物查（勘）验、市场调查、分析测算、听取意见、集体审议、中止或者终止等程序，适用本条例价格认定程序相关规定。
地方办理机关、事项与适用对象
-/
-- 限适用价格认定程序相关规定的明列程序。第一项取「价格认定复核」这类主体或条件，第二项取「人员指派」这类对应事项。
def listedPair_a2ba1dbb9968_33 (scope item : String) : Bool :=
  (["价格认定复核"] : List String).contains scope && (["人员指派", "实物查（勘）验", "市场调查", "分析测算", "听取意见", "集体审议", "中止", "终止"] : List String).contains item
theorem rule_a2ba1dbb9968_33 (s i : String) :
    listedPair_a2ba1dbb9968_33 s i = true ↔ s ∈ (["价格认定复核"] : List String) ∧ i ∈ (["人员指派", "实物查（勘）验", "市场调查", "分析测算", "听取意见", "集体审议", "中止", "终止"] : List String) := by
  simp only [listedPair_a2ba1dbb9968_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a2ba1dbb9968_33 "价格认定复核" "人员指派" = true := by decide
example : listedPair_a2ba1dbb9968_33 "价格认定复核" "终止" = true := by decide
example : listedPair_a2ba1dbb9968_33 "价格认定复核" "未列事项" = false := by decide
example : listedPair_a2ba1dbb9968_33 "未列对象" "终止" = false := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第十一条（节选）　本省加强与北京市、天津市及其他地区电力领域的沟通协作，协同提高区域电网互联互通和电力余缺互济能力，共同维护良好的电力协作、电力安全环境和秩序，提升电力供应能力。
地方办理机关、事项与适用对象
-/
-- 核对与本省加强沟通协作的领域。第一项取「北京市」这类主体或条件，第二项取「电力领域」这类对应事项。
def listedPair_7cba8fe9d43a_11 (scope item : String) : Bool :=
  (["北京市", "天津市", "其他地区"] : List String).contains scope && (["电力领域"] : List String).contains item
theorem rule_7cba8fe9d43a_11 (s i : String) :
    listedPair_7cba8fe9d43a_11 s i = true ↔ s ∈ (["北京市", "天津市", "其他地区"] : List String) ∧ i ∈ (["电力领域"] : List String) := by
  simp only [listedPair_7cba8fe9d43a_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7cba8fe9d43a_11 "北京市" "电力领域" = true := by decide
example : listedPair_7cba8fe9d43a_11 "其他地区" "电力领域" = true := by decide
example : listedPair_7cba8fe9d43a_11 "北京市" "未列事项" = false := by decide
example : listedPair_7cba8fe9d43a_11 "未列对象" "电力领域" = false := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第五十三条（节选）　社会征信机构及其获取的信用信息的管理，适用国务院《征信业管理条例》。
地方办理机关、事项与适用对象
-/
-- 信用信息限机构获取者，核对管理事项适用依据。第一项取「社会征信机构」这类主体或条件，第二项取「《征信业管理条例》」这类对应事项。
def listedPair_c80fa973b298_53 (scope item : String) : Bool :=
  (["社会征信机构", "信用信息"] : List String).contains scope && (["《征信业管理条例》"] : List String).contains item
theorem rule_c80fa973b298_53 (s i : String) :
    listedPair_c80fa973b298_53 s i = true ↔ s ∈ (["社会征信机构", "信用信息"] : List String) ∧ i ∈ (["《征信业管理条例》"] : List String) := by
  simp only [listedPair_c80fa973b298_53, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c80fa973b298_53 "社会征信机构" "《征信业管理条例》" = true := by decide
example : listedPair_c80fa973b298_53 "信用信息" "《征信业管理条例》" = true := by decide
example : listedPair_c80fa973b298_53 "社会征信机构" "未列事项" = false := by decide
example : listedPair_c80fa973b298_53 "未列对象" "《征信业管理条例》" = false := by decide

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十二条（节选）　赌资、赌具一律没收，赌博所得财物一律追缴，赌场上输欠、借欠的赌债一律无效。
地方办理机关、事项与适用对象
-/
-- 仅核第一分句，不与赌博所得的追缴或赌债效力混同。第一项取「赌资」这类主体或条件，第二项取「没收」这类对应事项。
def listedPair_993d59fb52a0_12 (scope item : String) : Bool :=
  (["赌资", "赌具"] : List String).contains scope && (["没收"] : List String).contains item
theorem rule_993d59fb52a0_12 (s i : String) :
    listedPair_993d59fb52a0_12 s i = true ↔ s ∈ (["赌资", "赌具"] : List String) ∧ i ∈ (["没收"] : List String) := by
  simp only [listedPair_993d59fb52a0_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_993d59fb52a0_12 "赌资" "没收" = true := by decide
example : listedPair_993d59fb52a0_12 "赌具" "没收" = true := by decide
example : listedPair_993d59fb52a0_12 "赌资" "未列事项" = false := by decide
example : listedPair_993d59fb52a0_12 "未列对象" "没收" = false := by decide

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十四条（节选）　本条例有关行政处罚的规定，均指参赌者个人。
地方办理机关、事项与适用对象
-/
-- 本条例处罚规定所指对象。第一项取「行政处罚」这类主体或条件，第二项取「参赌者个人」这类对应事项。
def listedPair_993d59fb52a0_24 (scope item : String) : Bool :=
  (["行政处罚"] : List String).contains scope && (["参赌者个人"] : List String).contains item
theorem rule_993d59fb52a0_24 (s i : String) :
    listedPair_993d59fb52a0_24 s i = true ↔ s ∈ (["行政处罚"] : List String) ∧ i ∈ (["参赌者个人"] : List String) := by
  simp only [listedPair_993d59fb52a0_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_993d59fb52a0_24 "行政处罚" "参赌者个人" = true := by decide
example : listedPair_993d59fb52a0_24 "行政处罚" "参赌者个人" = true := by decide
example : listedPair_993d59fb52a0_24 "行政处罚" "未列事项" = false := by decide
example : listedPair_993d59fb52a0_24 "未列对象" "参赌者个人" = false := by decide

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三条（节选）　科普工作是一项社会公益事业，是国家基础建设、基础教育和科学技术工作的重要组成部分，是推动经济和社会发展的一项长期战略任务。
地方办理机关、事项与适用对象
-/
-- 核对属于哪些领域的重要组成部分。第一项取「科普工作」这类主体或条件，第二项取「国家基础建设」这类对应事项。
def listedPair_a84fe293e96d_3 (scope item : String) : Bool :=
  (["科普工作"] : List String).contains scope && (["国家基础建设", "基础教育", "科学技术工作"] : List String).contains item
theorem rule_a84fe293e96d_3 (s i : String) :
    listedPair_a84fe293e96d_3 s i = true ↔ s ∈ (["科普工作"] : List String) ∧ i ∈ (["国家基础建设", "基础教育", "科学技术工作"] : List String) := by
  simp only [listedPair_a84fe293e96d_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a84fe293e96d_3 "科普工作" "国家基础建设" = true := by decide
example : listedPair_a84fe293e96d_3 "科普工作" "科学技术工作" = true := by decide
example : listedPair_a84fe293e96d_3 "科普工作" "未列事项" = false := by decide
example : listedPair_a84fe293e96d_3 "未列对象" "科学技术工作" = false := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十条（节选）　在突发事件应急处置中因抢险救助、财产征用、医疗救护、生活保障等事项支出的费用，由相关人民政府、事件责任方和事件处置受益方共同分担。
地方办理机关、事项与适用对象
-/
-- 仅核突发事件应急支出的共同负担人范围，未指定比例。第一项取「抢险救助」这类主体或条件，第二项取「相关人民政府」这类对应事项。
def listedPair_1479882e7e1d_40 (scope item : String) : Bool :=
  (["抢险救助", "财产征用", "医疗救护", "生活保障"] : List String).contains scope && (["相关人民政府", "事件责任方", "事件处置受益方"] : List String).contains item
theorem rule_1479882e7e1d_40 (s i : String) :
    listedPair_1479882e7e1d_40 s i = true ↔ s ∈ (["抢险救助", "财产征用", "医疗救护", "生活保障"] : List String) ∧ i ∈ (["相关人民政府", "事件责任方", "事件处置受益方"] : List String) := by
  simp only [listedPair_1479882e7e1d_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1479882e7e1d_40 "抢险救助" "相关人民政府" = true := by decide
example : listedPair_1479882e7e1d_40 "生活保障" "事件处置受益方" = true := by decide
example : listedPair_1479882e7e1d_40 "抢险救助" "未列事项" = false := by decide
example : listedPair_1479882e7e1d_40 "未列对象" "事件处置受益方" = false := by decide

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十条（节选）　对行政执法人员资格管理和持证上岗制度监督，包括行政执法人员通过行政执法资格考试，取得行政执法证件情况；
地方办理机关、事项与适用对象
-/
-- 限执法资格和持证上岗制度监督的前两项内容。第一项取「行政执法人员」这类主体或条件，第二项取「行政执法资格考试」这类对应事项。
def listedPair_a9b7f9daf9b9_10 (scope item : String) : Bool :=
  (["行政执法人员"] : List String).contains scope && (["行政执法资格考试", "行政执法证件"] : List String).contains item
theorem rule_a9b7f9daf9b9_10 (s i : String) :
    listedPair_a9b7f9daf9b9_10 s i = true ↔ s ∈ (["行政执法人员"] : List String) ∧ i ∈ (["行政执法资格考试", "行政执法证件"] : List String) := by
  simp only [listedPair_a9b7f9daf9b9_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a9b7f9daf9b9_10 "行政执法人员" "行政执法资格考试" = true := by decide
example : listedPair_a9b7f9daf9b9_10 "行政执法人员" "行政执法证件" = true := by decide
example : listedPair_a9b7f9daf9b9_10 "行政执法人员" "未列事项" = false := by decide
example : listedPair_a9b7f9daf9b9_10 "未列对象" "行政执法证件" = false := by decide

end LocalLaw.Supplement
