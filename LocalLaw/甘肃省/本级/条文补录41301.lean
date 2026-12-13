import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十三条（节选）　违反本条例第十六条第（四）、（五）、（六）项规定的，由敦煌市人民政府有关行政部门或者由其根据敦煌莫高窟保护管理机构的意见予以警告、责令改正或者限期恢复原状、赔偿损失，并可依法予以罚款。
制度、人员、事项和地区的法定对应
-/
-- 违反所引第十六条相应项的处理机关，意见征求及处分种类另计。第一项取「（四）」这类主体或条件，第二项取「敦煌市人民政府有关行政部门」这类对应事项。
def listedPair_5c4892e7d977_33 (scope item : String) : Bool :=
  (["（四）", "（五）", "（六）"] : List String).contains scope && (["敦煌市人民政府有关行政部门"] : List String).contains item
theorem rule_5c4892e7d977_33 (s i : String) :
    listedPair_5c4892e7d977_33 s i = true ↔ s ∈ (["（四）", "（五）", "（六）"] : List String) ∧ i ∈ (["敦煌市人民政府有关行政部门"] : List String) := by
  simp only [listedPair_5c4892e7d977_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5c4892e7d977_33 "（四）" "敦煌市人民政府有关行政部门" = true := by decide
example : listedPair_5c4892e7d977_33 "（六）" "敦煌市人民政府有关行政部门" = true := by decide
example : listedPair_5c4892e7d977_33 "（四）" "未列事项" = false := by decide
example : listedPair_5c4892e7d977_33 "未列对象" "敦煌市人民政府有关行政部门" = false := by decide

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第八条（节选）　国防教育主要是进行国防精神、国防历史、国防法制、国防常识、国防体育和人民防空等一般性知识的教育，使公民都懂得国防的地位和作用、公民的国防义务和权利。
制度、人员、事项和地区的法定对应
-/
-- 一般性知识教育的部分内容。第一项取「国防教育」这类主体或条件，第二项取「国防历史」这类对应事项。
def listedPair_4bb9b6de2c35_8 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["国防历史", "国防法制", "国防常识", "国防体育"] : List String).contains item
theorem rule_4bb9b6de2c35_8 (s i : String) :
    listedPair_4bb9b6de2c35_8 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["国防历史", "国防法制", "国防常识", "国防体育"] : List String) := by
  simp only [listedPair_4bb9b6de2c35_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4bb9b6de2c35_8 "国防教育" "国防历史" = true := by decide
example : listedPair_4bb9b6de2c35_8 "国防教育" "国防体育" = true := by decide
example : listedPair_4bb9b6de2c35_8 "国防教育" "未列事项" = false := by decide
example : listedPair_4bb9b6de2c35_8 "未列对象" "国防体育" = false := by decide

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第四十一条（节选）　本条例所称见义勇为人员家属，包括见义勇为人员的配偶、父母、子女，以及依靠见义勇为人员生活的十八周岁以下的弟妹、见义勇为人员自幼依靠其抚养长大现在又必须依靠见义勇为人员生活的其他人员。
制度、人员、事项和地区的法定对应
-/
-- 首组亲属，不含附条件的其他人员。第一项取「见义勇为人员家属」这类主体或条件，第二项取「配偶」这类对应事项。
def listedPair_17d1838a5481_41 (scope item : String) : Bool :=
  (["见义勇为人员家属"] : List String).contains scope && (["配偶", "父母", "子女"] : List String).contains item
theorem rule_17d1838a5481_41 (s i : String) :
    listedPair_17d1838a5481_41 s i = true ↔ s ∈ (["见义勇为人员家属"] : List String) ∧ i ∈ (["配偶", "父母", "子女"] : List String) := by
  simp only [listedPair_17d1838a5481_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_17d1838a5481_41 "见义勇为人员家属" "配偶" = true := by decide
example : listedPair_17d1838a5481_41 "见义勇为人员家属" "子女" = true := by decide
example : listedPair_17d1838a5481_41 "见义勇为人员家属" "未列事项" = false := by decide
example : listedPair_17d1838a5481_41 "未列对象" "子女" = false := by decide

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十七条（节选）　要重视发展师范教育，优先办好高、中等师范院校、教师进修院校，并充分发挥其他院校的潜力，培养、培训义务教育所需师资。
制度、人员、事项和地区的法定对应
-/
-- 优先办好的部分院校。第一项取「师范教育」这类主体或条件，第二项取「中等师范院校」这类对应事项。
def listedPair_8ea3a0226edc_17 (scope item : String) : Bool :=
  (["师范教育"] : List String).contains scope && (["中等师范院校", "教师进修院校"] : List String).contains item
theorem rule_8ea3a0226edc_17 (s i : String) :
    listedPair_8ea3a0226edc_17 s i = true ↔ s ∈ (["师范教育"] : List String) ∧ i ∈ (["中等师范院校", "教师进修院校"] : List String) := by
  simp only [listedPair_8ea3a0226edc_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8ea3a0226edc_17 "师范教育" "中等师范院校" = true := by decide
example : listedPair_8ea3a0226edc_17 "师范教育" "教师进修院校" = true := by decide
example : listedPair_8ea3a0226edc_17 "师范教育" "未列事项" = false := by decide
example : listedPair_8ea3a0226edc_17 "未列对象" "教师进修院校" = false := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第一条（节选）　为了实施《中华人民共和国人民防空法》，结合本省实际，制定本办法。
制度、人员、事项和地区的法定对应
-/
-- 本省制定办法明示实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国人民防空法」这类对应事项。
def listedPair_02d3bc83e797_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国人民防空法"] : List String).contains item
theorem rule_02d3bc83e797_1 (s i : String) :
    listedPair_02d3bc83e797_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国人民防空法"] : List String) := by
  simp only [listedPair_02d3bc83e797_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_02d3bc83e797_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_02d3bc83e797_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_02d3bc83e797_1 "本办法" "未列事项" = false := by decide
example : listedPair_02d3bc83e797_1 "未列对象" "中华人民共和国人民防空法" = false := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十条（节选）　禁止制作、复制、出版、发布、传播含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自杀、恐怖主义、分裂主义、极端主义等危害未成年人身心健康内容的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等。
制度、人员、事项和地区的法定对应
-/
-- 仅限含原文所列危害未成年人身心健康内容的作品。第一项取「制作」这类主体或条件，第二项取「图书」这类对应事项。
def listedPair_48f5db816f89_40 (scope item : String) : Bool :=
  (["制作", "复制", "出版", "发布", "传播"] : List String).contains scope && (["图书", "报刊", "电影", "广播电视节目", "舞台艺术作品", "音像制品", "电子出版物", "网络信息"] : List String).contains item
theorem rule_48f5db816f89_40 (s i : String) :
    listedPair_48f5db816f89_40 s i = true ↔ s ∈ (["制作", "复制", "出版", "发布", "传播"] : List String) ∧ i ∈ (["图书", "报刊", "电影", "广播电视节目", "舞台艺术作品", "音像制品", "电子出版物", "网络信息"] : List String) := by
  simp only [listedPair_48f5db816f89_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_48f5db816f89_40 "制作" "图书" = true := by decide
example : listedPair_48f5db816f89_40 "传播" "网络信息" = true := by decide
example : listedPair_48f5db816f89_40 "制作" "未列事项" = false := by decide
example : listedPair_48f5db816f89_40 "未列对象" "网络信息" = false := by decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第四条（节选）　本省集会、游行、示威的主管机关，是集会、游行、示威举行地的县（市、区）公安局（公安分局）；
制度、人员、事项和地区的法定对应
-/
-- 以举行地确定的一般管辖机关，跨区域另计。第一项取「集会」这类主体或条件，第二项取「县（市、区）公安局（公安分局）」这类对应事项。
def listedPair_2076942d25df_4 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["县（市、区）公安局（公安分局）"] : List String).contains item
theorem rule_2076942d25df_4 (s i : String) :
    listedPair_2076942d25df_4 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["县（市、区）公安局（公安分局）"] : List String) := by
  simp only [listedPair_2076942d25df_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2076942d25df_4 "集会" "县（市、区）公安局（公安分局）" = true := by decide
example : listedPair_2076942d25df_4 "示威" "县（市、区）公安局（公安分局）" = true := by decide
example : listedPair_2076942d25df_4 "集会" "未列事项" = false := by decide
example : listedPair_2076942d25df_4 "未列对象" "县（市、区）公安局（公安分局）" = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十二条（节选）　工程造林应当制定林业有害生物防治方案，实行同步规划、同步实施、同步检查验收的制度。
制度、人员、事项和地区的法定对应
-/
-- 防治方案的同步管理要求。第一项取「工程造林」这类主体或条件，第二项取「同步规划」这类对应事项。
def listedPair_633c78c6f876_12 (scope item : String) : Bool :=
  (["工程造林"] : List String).contains scope && (["同步规划", "同步实施", "同步检查验收"] : List String).contains item
theorem rule_633c78c6f876_12 (s i : String) :
    listedPair_633c78c6f876_12 s i = true ↔ s ∈ (["工程造林"] : List String) ∧ i ∈ (["同步规划", "同步实施", "同步检查验收"] : List String) := by
  simp only [listedPair_633c78c6f876_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_633c78c6f876_12 "工程造林" "同步规划" = true := by decide
example : listedPair_633c78c6f876_12 "工程造林" "同步检查验收" = true := by decide
example : listedPair_633c78c6f876_12 "工程造林" "未列事项" = false := by decide
example : listedPair_633c78c6f876_12 "未列对象" "同步检查验收" = false := by decide

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十四条（节选）　国有苗圃和林木良种繁育基地要发挥科技示范、辐射带动作用，采用新技术、新设备开展生产活动，保质保量完成育苗生产任务。
制度、人员、事项和地区的法定对应
-/
-- 要求发挥的作用。第一项取「国有苗圃」这类主体或条件，第二项取「科技示范」这类对应事项。
def listedPair_72699bfb0296_14 (scope item : String) : Bool :=
  (["国有苗圃", "林木良种繁育基地"] : List String).contains scope && (["科技示范", "辐射带动"] : List String).contains item
theorem rule_72699bfb0296_14 (s i : String) :
    listedPair_72699bfb0296_14 s i = true ↔ s ∈ (["国有苗圃", "林木良种繁育基地"] : List String) ∧ i ∈ (["科技示范", "辐射带动"] : List String) := by
  simp only [listedPair_72699bfb0296_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_72699bfb0296_14 "国有苗圃" "科技示范" = true := by decide
example : listedPair_72699bfb0296_14 "林木良种繁育基地" "辐射带动" = true := by decide
example : listedPair_72699bfb0296_14 "国有苗圃" "未列事项" = false := by decide
example : listedPair_72699bfb0296_14 "未列对象" "辐射带动" = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四条（节选）　民兵、预备役工作应当适应国防建设要求和经济社会发展需要，坚持平战结合、劳武结合、军民融合和注重质量的原则。
制度、人员、事项和地区的法定对应
-/
-- 工作应坚持的原则。第一项取「民兵、预备役工作」这类主体或条件，第二项取「平战结合」这类对应事项。
def listedPair_42a50e4b00ba_4 (scope item : String) : Bool :=
  (["民兵、预备役工作"] : List String).contains scope && (["平战结合", "劳武结合", "军民融合", "注重质量"] : List String).contains item
theorem rule_42a50e4b00ba_4 (s i : String) :
    listedPair_42a50e4b00ba_4 s i = true ↔ s ∈ (["民兵、预备役工作"] : List String) ∧ i ∈ (["平战结合", "劳武结合", "军民融合", "注重质量"] : List String) := by
  simp only [listedPair_42a50e4b00ba_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a50e4b00ba_4 "民兵、预备役工作" "平战结合" = true := by decide
example : listedPair_42a50e4b00ba_4 "民兵、预备役工作" "注重质量" = true := by decide
example : listedPair_42a50e4b00ba_4 "民兵、预备役工作" "未列事项" = false := by decide
example : listedPair_42a50e4b00ba_4 "未列对象" "注重质量" = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十条（节选）　依法参加民兵、预备役组织或者以其他形式服预备役是适龄公民应尽的义务，其合法权益受法律保护。
制度、人员、事项和地区的法定对应
-/
-- 依法参加原文所列组织或以其他形式服预备役者的权益。第一项取「适龄公民」这类主体或条件，第二项取「合法权益受法律保护」这类对应事项。
def listedPair_42a50e4b00ba_10 (scope item : String) : Bool :=
  (["适龄公民"] : List String).contains scope && (["合法权益受法律保护"] : List String).contains item
theorem rule_42a50e4b00ba_10 (s i : String) :
    listedPair_42a50e4b00ba_10 s i = true ↔ s ∈ (["适龄公民"] : List String) ∧ i ∈ (["合法权益受法律保护"] : List String) := by
  simp only [listedPair_42a50e4b00ba_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a50e4b00ba_10 "适龄公民" "合法权益受法律保护" = true := by decide
example : listedPair_42a50e4b00ba_10 "适龄公民" "合法权益受法律保护" = true := by decide
example : listedPair_42a50e4b00ba_10 "适龄公民" "未列事项" = false := by decide
example : listedPair_42a50e4b00ba_10 "未列对象" "合法权益受法律保护" = false := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十二条（节选）　对符合条件的救助对象，可采取发放临时救助金、发放实物、提供转介服务等方式实施救助。
制度、人员、事项和地区的法定对应
-/
-- 救助可选方式。第一项取「符合条件的救助对象」这类主体或条件，第二项取「发放临时救助金」这类对应事项。
def listedPair_341d47226214_52 (scope item : String) : Bool :=
  (["符合条件的救助对象"] : List String).contains scope && (["发放临时救助金", "发放实物", "提供转介服务"] : List String).contains item
theorem rule_341d47226214_52 (s i : String) :
    listedPair_341d47226214_52 s i = true ↔ s ∈ (["符合条件的救助对象"] : List String) ∧ i ∈ (["发放临时救助金", "发放实物", "提供转介服务"] : List String) := by
  simp only [listedPair_341d47226214_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_341d47226214_52 "符合条件的救助对象" "发放临时救助金" = true := by decide
example : listedPair_341d47226214_52 "符合条件的救助对象" "提供转介服务" = true := by decide
example : listedPair_341d47226214_52 "符合条件的救助对象" "未列事项" = false := by decide
example : listedPair_341d47226214_52 "未列对象" "提供转介服务" = false := by decide

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二十八条（节选）　列入重点监控用水单位名录的用水单位，应当按照国家技术标准和规程，组织开展水平衡测试，改进用水工艺或者方法，提高水的利用率。
制度、人员、事项和地区的法定对应
-/
-- 列名单位须按标准规程组织的事项。第一项取「重点监控用水单位名录」这类主体或条件，第二项取「水平衡测试」这类对应事项。
def listedPair_6a8723e49c97_28 (scope item : String) : Bool :=
  (["重点监控用水单位名录"] : List String).contains scope && (["水平衡测试"] : List String).contains item
theorem rule_6a8723e49c97_28 (s i : String) :
    listedPair_6a8723e49c97_28 s i = true ↔ s ∈ (["重点监控用水单位名录"] : List String) ∧ i ∈ (["水平衡测试"] : List String) := by
  simp only [listedPair_6a8723e49c97_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6a8723e49c97_28 "重点监控用水单位名录" "水平衡测试" = true := by decide
example : listedPair_6a8723e49c97_28 "重点监控用水单位名录" "水平衡测试" = true := by decide
example : listedPair_6a8723e49c97_28 "重点监控用水单位名录" "未列事项" = false := by decide
example : listedPair_6a8723e49c97_28 "未列对象" "水平衡测试" = false := by decide

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第十二条（节选）　水资源贫乏区域，水土流失易发区、沙化区等生态脆弱区域，历史遗留的挖损、塌陷、压占等造成土地严重损毁且难以恢复的区域，安全利用类耕地，易受自然灾害损毁的区域以及滩涂等区域为高标准农田建设限制区域。
制度、人员、事项和地区的法定对应
-/
-- 只译限制类别的明确对象，禁止区域另计。第一项取「水资源贫乏区域」这类主体或条件，第二项取「高标准农田建设限制区域」这类对应事项。
def listedPair_49d6357abb60_12 (scope item : String) : Bool :=
  (["水资源贫乏区域", "安全利用类耕地", "易受自然灾害损毁的区域"] : List String).contains scope && (["高标准农田建设限制区域"] : List String).contains item
theorem rule_49d6357abb60_12 (s i : String) :
    listedPair_49d6357abb60_12 s i = true ↔ s ∈ (["水资源贫乏区域", "安全利用类耕地", "易受自然灾害损毁的区域"] : List String) ∧ i ∈ (["高标准农田建设限制区域"] : List String) := by
  simp only [listedPair_49d6357abb60_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_49d6357abb60_12 "水资源贫乏区域" "高标准农田建设限制区域" = true := by decide
example : listedPair_49d6357abb60_12 "易受自然灾害损毁的区域" "高标准农田建设限制区域" = true := by decide
example : listedPair_49d6357abb60_12 "水资源贫乏区域" "未列事项" = false := by decide
example : listedPair_49d6357abb60_12 "未列对象" "高标准农田建设限制区域" = false := by decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第二条（节选）　保护区属国家级森林和野生动物类型自然保护区。
制度、人员、事项和地区的法定对应
-/
-- 保护区的法定类别。第一项取「保护区」这类主体或条件，第二项取「国家级森林和野生动物类型自然保护区」这类对应事项。
def listedPair_1e1f4e18ed9e_2 (scope item : String) : Bool :=
  (["保护区"] : List String).contains scope && (["国家级森林和野生动物类型自然保护区"] : List String).contains item
theorem rule_1e1f4e18ed9e_2 (s i : String) :
    listedPair_1e1f4e18ed9e_2 s i = true ↔ s ∈ (["保护区"] : List String) ∧ i ∈ (["国家级森林和野生动物类型自然保护区"] : List String) := by
  simp only [listedPair_1e1f4e18ed9e_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e1f4e18ed9e_2 "保护区" "国家级森林和野生动物类型自然保护区" = true := by decide
example : listedPair_1e1f4e18ed9e_2 "保护区" "国家级森林和野生动物类型自然保护区" = true := by decide
example : listedPair_1e1f4e18ed9e_2 "保护区" "未列事项" = false := by decide
example : listedPair_1e1f4e18ed9e_2 "未列对象" "国家级森林和野生动物类型自然保护区" = false := by decide

end LocalLaw.Supplement
