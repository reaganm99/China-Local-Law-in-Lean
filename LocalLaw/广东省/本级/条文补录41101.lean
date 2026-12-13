import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十条（节选）　自贸试验区在金融、航运、商贸、专业服务、文化服务、社会服务等现代服务业和新一代信息技术、装备制造等先进制造业领域扩大开放，逐步减少或者取消对国内外投资的准入限制。
法规适用、工作职责和服务内容
-/
-- 扩大开放的领域。第一项取「自贸试验区」这类主体或条件，第二项取「金融」这类对应事项。
def listedPair_15853e7aa7af_20 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["金融", "航运", "商贸", "专业服务", "文化服务", "社会服务", "新一代信息技术", "装备制造"] : List String).contains item
theorem rule_15853e7aa7af_20 (s i : String) :
    listedPair_15853e7aa7af_20 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["金融", "航运", "商贸", "专业服务", "文化服务", "社会服务", "新一代信息技术", "装备制造"] : List String) := by
  simp only [listedPair_15853e7aa7af_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_20 "自贸试验区" "金融" = true := by decide
example : listedPair_15853e7aa7af_20 "自贸试验区" "装备制造" = true := by decide
example : listedPair_15853e7aa7af_20 "自贸试验区" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_20 "未列对象" "装备制造" = false := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十七条（节选）　加强与"一带一路"沿线国家自贸园区合作，探索建立自贸试验区片区与"一带一路"沿线自贸园区之间税收互惠制度，以及双方口岸执法机构之间以"信息互换、监管互认、执法互助"为基本内容的合作机制。
法规适用、工作职责和服务内容
-/
-- 限一带一路沿线相关合作，制度处于探索阶段。第一项取「沿线国家自贸园区」这类主体或条件，第二项取「税收互惠制度」这类对应事项。
def listedPair_15853e7aa7af_57 (scope item : String) : Bool :=
  (["沿线国家自贸园区"] : List String).contains scope && (["税收互惠制度"] : List String).contains item
theorem rule_15853e7aa7af_57 (s i : String) :
    listedPair_15853e7aa7af_57 s i = true ↔ s ∈ (["沿线国家自贸园区"] : List String) ∧ i ∈ (["税收互惠制度"] : List String) := by
  simp only [listedPair_15853e7aa7af_57, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_57 "沿线国家自贸园区" "税收互惠制度" = true := by decide
example : listedPair_15853e7aa7af_57 "沿线国家自贸园区" "税收互惠制度" = true := by decide
example : listedPair_15853e7aa7af_57 "沿线国家自贸园区" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_57 "未列对象" "税收互惠制度" = false := by decide

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十四条（节选）　对举报有功者给予奖励。
法规适用、工作职责和服务内容
-/
-- 核对首句奖励对象，不区分重奖。第一项取「举报有功者」这类主体或条件，第二项取「奖励」这类对应事项。
def listedPair_faca61ffbb45_14 (scope item : String) : Bool :=
  (["举报有功者"] : List String).contains scope && (["奖励"] : List String).contains item
theorem rule_faca61ffbb45_14 (s i : String) :
    listedPair_faca61ffbb45_14 s i = true ↔ s ∈ (["举报有功者"] : List String) ∧ i ∈ (["奖励"] : List String) := by
  simp only [listedPair_faca61ffbb45_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_faca61ffbb45_14 "举报有功者" "奖励" = true := by decide
example : listedPair_faca61ffbb45_14 "举报有功者" "奖励" = true := by decide
example : listedPair_faca61ffbb45_14 "举报有功者" "未列事项" = false := by decide
example : listedPair_faca61ffbb45_14 "未列对象" "奖励" = false := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会以及其他有关社会团体，结合各自工作对象的特点，协助人民政府开展国防教育。
法规适用、工作职责和服务内容
-/
-- 结合工作对象特点协助人民政府开展的教育。第一项取「工会」这类主体或条件，第二项取「国防教育」这类对应事项。
def listedPair_39cdaeadabad_8 (scope item : String) : Bool :=
  (["工会", "共产主义青年团", "妇女联合会"] : List String).contains scope && (["国防教育"] : List String).contains item
theorem rule_39cdaeadabad_8 (s i : String) :
    listedPair_39cdaeadabad_8 s i = true ↔ s ∈ (["工会", "共产主义青年团", "妇女联合会"] : List String) ∧ i ∈ (["国防教育"] : List String) := by
  simp only [listedPair_39cdaeadabad_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_39cdaeadabad_8 "工会" "国防教育" = true := by decide
example : listedPair_39cdaeadabad_8 "妇女联合会" "国防教育" = true := by decide
example : listedPair_39cdaeadabad_8 "工会" "未列事项" = false := by decide
example : listedPair_39cdaeadabad_8 "未列对象" "国防教育" = false := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十三条（节选）　国防教育应当向全社会普及，重点对领导干部、青少年学生和民兵、预备役人员开展国防教育。
法规适用、工作职责和服务内容
-/
-- 重点教育对象，不限于这些对象。第一项取「领导干部」这类主体或条件，第二项取「国防教育」这类对应事项。
def listedPair_39cdaeadabad_13 (scope item : String) : Bool :=
  (["领导干部", "青少年学生", "民兵", "预备役人员"] : List String).contains scope && (["国防教育"] : List String).contains item
theorem rule_39cdaeadabad_13 (s i : String) :
    listedPair_39cdaeadabad_13 s i = true ↔ s ∈ (["领导干部", "青少年学生", "民兵", "预备役人员"] : List String) ∧ i ∈ (["国防教育"] : List String) := by
  simp only [listedPair_39cdaeadabad_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_39cdaeadabad_13 "领导干部" "国防教育" = true := by decide
example : listedPair_39cdaeadabad_13 "预备役人员" "国防教育" = true := by decide
example : listedPair_39cdaeadabad_13 "领导干部" "未列事项" = false := by decide
example : listedPair_39cdaeadabad_13 "未列对象" "国防教育" = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第一条（节选）　为贯彻实施《中华人民共和国人民防空法》（以下简称《人民防空法》），结合本省实际，制定本办法。
法规适用、工作职责和服务内容
-/
-- 本省制定办法所实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国人民防空法」这类对应事项。
def listedPair_310e80837642_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国人民防空法"] : List String).contains item
theorem rule_310e80837642_1 (s i : String) :
    listedPair_310e80837642_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国人民防空法"] : List String) := by
  simp only [listedPair_310e80837642_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_310e80837642_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_310e80837642_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_310e80837642_1 "本办法" "未列事项" = false := by decide
example : listedPair_310e80837642_1 "未列对象" "中华人民共和国人民防空法" = false := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十七条（节选）　矿山特种作业人员的考核，按照国家《特种作业人员安全技术考核管理规则》的规定进行，未取得特种作业人员操作资格证书的，不准上岗作业。
法规适用、工作职责和服务内容
-/
-- 考核所依据的规范。第一项取「矿山特种作业人员」这类主体或条件，第二项取「特种作业人员安全技术考核管理规则」这类对应事项。
def listedPair_0450a1482a92_17 (scope item : String) : Bool :=
  (["矿山特种作业人员"] : List String).contains scope && (["特种作业人员安全技术考核管理规则"] : List String).contains item
theorem rule_0450a1482a92_17 (s i : String) :
    listedPair_0450a1482a92_17 s i = true ↔ s ∈ (["矿山特种作业人员"] : List String) ∧ i ∈ (["特种作业人员安全技术考核管理规则"] : List String) := by
  simp only [listedPair_0450a1482a92_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0450a1482a92_17 "矿山特种作业人员" "特种作业人员安全技术考核管理规则" = true := by decide
example : listedPair_0450a1482a92_17 "矿山特种作业人员" "特种作业人员安全技术考核管理规则" = true := by decide
example : listedPair_0450a1482a92_17 "矿山特种作业人员" "未列事项" = false := by decide
example : listedPair_0450a1482a92_17 "未列对象" "特种作业人员安全技术考核管理规则" = false := by decide

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第三条（节选）　封山育林是指对具有天然下种或者萌蘖能力的疏林地、无立木林地、宜林地、灌丛实施封禁，保护植物的自然繁殖生长，并辅以人工促进手段，促使恢复形成森林或者灌草植被；
法规适用、工作职责和服务内容
-/
-- 限具有天然下种或萌蘖能力的对象。第一项取「封山育林」这类主体或条件，第二项取「疏林地」这类对应事项。
def listedPair_5507fd7bc510_3 (scope item : String) : Bool :=
  (["封山育林"] : List String).contains scope && (["疏林地", "无立木林地", "宜林地", "灌丛"] : List String).contains item
theorem rule_5507fd7bc510_3 (s i : String) :
    listedPair_5507fd7bc510_3 s i = true ↔ s ∈ (["封山育林"] : List String) ∧ i ∈ (["疏林地", "无立木林地", "宜林地", "灌丛"] : List String) := by
  simp only [listedPair_5507fd7bc510_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5507fd7bc510_3 "封山育林" "疏林地" = true := by decide
example : listedPair_5507fd7bc510_3 "封山育林" "灌丛" = true := by decide
example : listedPair_5507fd7bc510_3 "封山育林" "未列事项" = false := by decide
example : listedPair_5507fd7bc510_3 "未列对象" "灌丛" = false := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十六条（节选）　工伤保险基金存入社会保障基金财政专户并按照同期城乡居民储蓄存款利率计息，所得利息全部转入工伤保险基金。
法规适用、工作职责和服务内容
-/
-- 存入财政专户的工伤保险基金利息全部转入该基金。第一项取「所得利息」这类主体或条件，第二项取「工伤保险基金」这类对应事项。
def listedPair_bc79c915c2e6_46 (scope item : String) : Bool :=
  (["所得利息"] : List String).contains scope && (["工伤保险基金"] : List String).contains item
theorem rule_bc79c915c2e6_46 (s i : String) :
    listedPair_bc79c915c2e6_46 s i = true ↔ s ∈ (["所得利息"] : List String) ∧ i ∈ (["工伤保险基金"] : List String) := by
  simp only [listedPair_bc79c915c2e6_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bc79c915c2e6_46 "所得利息" "工伤保险基金" = true := by decide
example : listedPair_bc79c915c2e6_46 "所得利息" "工伤保险基金" = true := by decide
example : listedPair_bc79c915c2e6_46 "所得利息" "未列事项" = false := by decide
example : listedPair_bc79c915c2e6_46 "未列对象" "工伤保险基金" = false := by decide

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十九条（节选）　发挥优秀企业家示范带动作用，树立企业家先进典型，按照规定表彰优秀企业家，营造尊重企业家价值、鼓励企业家创新、发挥企业家作用的社会氛围，增强企业家的荣誉感和社会价值感。
法规适用、工作职责和服务内容
-/
-- 发挥示范作用并按规定给予表彰。第一项取「优秀企业家」这类主体或条件，第二项取「示范带动作用」这类对应事项。
def listedPair_ddb64f830ec8_29 (scope item : String) : Bool :=
  (["优秀企业家"] : List String).contains scope && (["示范带动作用", "按照规定表彰"] : List String).contains item
theorem rule_ddb64f830ec8_29 (s i : String) :
    listedPair_ddb64f830ec8_29 s i = true ↔ s ∈ (["优秀企业家"] : List String) ∧ i ∈ (["示范带动作用", "按照规定表彰"] : List String) := by
  simp only [listedPair_ddb64f830ec8_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ddb64f830ec8_29 "优秀企业家" "示范带动作用" = true := by decide
example : listedPair_ddb64f830ec8_29 "优秀企业家" "按照规定表彰" = true := by decide
example : listedPair_ddb64f830ec8_29 "优秀企业家" "未列事项" = false := by decide
example : listedPair_ddb64f830ec8_29 "未列对象" "按照规定表彰" = false := by decide

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第七条（节选）　社会养老保险以中华人民共和国居民身份证号作为被保险人唯一和终身的社会保障号。
法规适用、工作职责和服务内容
-/
-- 被保险人唯一终身社会保障号的来源。第一项取「社会养老保险」这类主体或条件，第二项取「中华人民共和国居民身份证号」这类对应事项。
def listedPair_dbc68c29efae_7 (scope item : String) : Bool :=
  (["社会养老保险"] : List String).contains scope && (["中华人民共和国居民身份证号"] : List String).contains item
theorem rule_dbc68c29efae_7 (s i : String) :
    listedPair_dbc68c29efae_7 s i = true ↔ s ∈ (["社会养老保险"] : List String) ∧ i ∈ (["中华人民共和国居民身份证号"] : List String) := by
  simp only [listedPair_dbc68c29efae_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dbc68c29efae_7 "社会养老保险" "中华人民共和国居民身份证号" = true := by decide
example : listedPair_dbc68c29efae_7 "社会养老保险" "中华人民共和国居民身份证号" = true := by decide
example : listedPair_dbc68c29efae_7 "社会养老保险" "未列事项" = false := by decide
example : listedPair_dbc68c29efae_7 "未列对象" "中华人民共和国居民身份证号" = false := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十二条（节选）　对行政执法责任制落实情况的监督，包括行政执法主体资格认证、行政执法人员持证上岗和资格管理、行政裁量权基准等。
法规适用、工作职责和服务内容
-/
-- 对制度落实的监督事项。第一项取「行政执法责任制」这类主体或条件，第二项取「行政执法主体资格认证」这类对应事项。
def listedPair_c63a87e21e80_12 (scope item : String) : Bool :=
  (["行政执法责任制"] : List String).contains scope && (["行政执法主体资格认证", "行政执法人员持证上岗", "资格管理"] : List String).contains item
theorem rule_c63a87e21e80_12 (s i : String) :
    listedPair_c63a87e21e80_12 s i = true ↔ s ∈ (["行政执法责任制"] : List String) ∧ i ∈ (["行政执法主体资格认证", "行政执法人员持证上岗", "资格管理"] : List String) := by
  simp only [listedPair_c63a87e21e80_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c63a87e21e80_12 "行政执法责任制" "行政执法主体资格认证" = true := by decide
example : listedPair_c63a87e21e80_12 "行政执法责任制" "资格管理" = true := by decide
example : listedPair_c63a87e21e80_12 "行政执法责任制" "未列事项" = false := by decide
example : listedPair_c63a87e21e80_12 "未列对象" "资格管理" = false := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十四条（节选）　对行政执法全过程记录制度落实情况的监督，包括行政执法具体操作流程的制定和对登记立案、监督检查、调查取证、行政决定等活动的全过程记录的情况。
法规适用、工作职责和服务内容
-/
-- 所列监督涉及的执法环节。第一项取「行政执法全过程记录制度」这类主体或条件，第二项取「登记立案」这类对应事项。
def listedPair_c63a87e21e80_14 (scope item : String) : Bool :=
  (["行政执法全过程记录制度"] : List String).contains scope && (["登记立案", "监督检查", "调查取证"] : List String).contains item
theorem rule_c63a87e21e80_14 (s i : String) :
    listedPair_c63a87e21e80_14 s i = true ↔ s ∈ (["行政执法全过程记录制度"] : List String) ∧ i ∈ (["登记立案", "监督检查", "调查取证"] : List String) := by
  simp only [listedPair_c63a87e21e80_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c63a87e21e80_14 "行政执法全过程记录制度" "登记立案" = true := by decide
example : listedPair_c63a87e21e80_14 "行政执法全过程记录制度" "调查取证" = true := by decide
example : listedPair_c63a87e21e80_14 "行政执法全过程记录制度" "未列事项" = false := by decide
example : listedPair_c63a87e21e80_14 "未列对象" "调查取证" = false := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十一条（节选）　涉密计算机信息系统按照所处理信息的最高密级，由低到高分为秘密、机密、绝密三个等级，并实行涉密计算机信息系统分级保护。
法规适用、工作职责和服务内容
-/
-- 仅核对以所处理信息最高密级划分的名称。第一项取「涉密计算机信息系统」这类主体或条件，第二项取「秘密」这类对应事项。
def listedPair_ff0f08617738_21 (scope item : String) : Bool :=
  (["涉密计算机信息系统"] : List String).contains scope && (["秘密", "机密", "绝密"] : List String).contains item
theorem rule_ff0f08617738_21 (s i : String) :
    listedPair_ff0f08617738_21 s i = true ↔ s ∈ (["涉密计算机信息系统"] : List String) ∧ i ∈ (["秘密", "机密", "绝密"] : List String) := by
  simp only [listedPair_ff0f08617738_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff0f08617738_21 "涉密计算机信息系统" "秘密" = true := by decide
example : listedPair_ff0f08617738_21 "涉密计算机信息系统" "绝密" = true := by decide
example : listedPair_ff0f08617738_21 "涉密计算机信息系统" "未列事项" = false := by decide
example : listedPair_ff0f08617738_21 "未列对象" "绝密" = false := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十五条（节选）　全社会成员应当自觉遵守禁止食用野生动物的规定，移风易俗，养成科学健康文明的生活方式。
法规适用、工作职责和服务内容
-/
-- 公民生活方式要求。第一项取「全社会成员」这类主体或条件，第二项取「遵守禁止食用野生动物的规定」这类对应事项。
def listedPair_325032f06bc0_35 (scope item : String) : Bool :=
  (["全社会成员"] : List String).contains scope && (["遵守禁止食用野生动物的规定", "移风易俗"] : List String).contains item
theorem rule_325032f06bc0_35 (s i : String) :
    listedPair_325032f06bc0_35 s i = true ↔ s ∈ (["全社会成员"] : List String) ∧ i ∈ (["遵守禁止食用野生动物的规定", "移风易俗"] : List String) := by
  simp only [listedPair_325032f06bc0_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_325032f06bc0_35 "全社会成员" "遵守禁止食用野生动物的规定" = true := by decide
example : listedPair_325032f06bc0_35 "全社会成员" "移风易俗" = true := by decide
example : listedPair_325032f06bc0_35 "全社会成员" "未列事项" = false := by decide
example : listedPair_325032f06bc0_35 "未列对象" "移风易俗" = false := by decide

end LocalLaw.Supplement
