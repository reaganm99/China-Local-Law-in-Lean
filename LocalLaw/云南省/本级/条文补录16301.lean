import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十三条（节选）　云龙水库及输水设施产权单位，在云龙水库保护和管理工作中履行下列主要职责：（一）保障正常、安全、规范供水；（二）制定云龙水库年度蓄水供水计划，执行防汛抗旱指令；
按引导语核对前两项义务
-/
def check_59a511bca632_13 : Rule :=
  ⟨"云龙水库及输水设施产权单位，在云龙水库保护和管理工作中履行下列主要职责", .must, "保障正常、安全、规范供水", "制定云龙水库年度蓄水供水计划，执行防汛抗旱指令"⟩
theorem rule_59a511bca632_13 (e : Evidence) (i : Position) :
    review check_59a511bca632_13 e i = .fulfilled ↔
    e.applies check_59a511bca632_13 i (words check_59a511bca632_13 i) = .yes ∧
    e.fact check_59a511bca632_13 i (words check_59a511bca632_13 i) = .yes :=
  positive_iff check_59a511bca632_13 e i
example : tests check_59a511bca632_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十四条（节选）　下列人员流动，须经所在单位同意：（一）参加县级以上人民政府确定的重点建设工程、科技攻关项目的；（二）在特殊岗位从事特殊工作的；
按引导语核对前两项的归属
-/
def check_0f5246af47fb_14 : Rule :=
  ⟨"下列人员流动，须经所在单位同意", .member, "参加县级以上人民政府确定的重点建设工程、科技攻关项目的", "在特殊岗位从事特殊工作的"⟩
theorem rule_0f5246af47fb_14 (e : Evidence) (i : Position) :
    review check_0f5246af47fb_14 e i = .listed ↔
    e.applies check_0f5246af47fb_14 i (words check_0f5246af47fb_14 i) = .yes ∧
    e.fact check_0f5246af47fb_14 i (words check_0f5246af47fb_14 i) = .yes :=
  positive_iff check_0f5246af47fb_14 e i
example : tests check_0f5246af47fb_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第七条（节选）　基本养老保险基金的来源：（一）用人单位及其从业人员缴纳的基本养老保险费；（二）财政投入的基本养老保险金；
按引导语核对前两项的归属
-/
def check_b22d08aeb300_7 : Rule :=
  ⟨"基本养老保险基金的来源", .member, "用人单位及其从业人员缴纳的基本养老保险费", "财政投入的基本养老保险金"⟩
theorem rule_b22d08aeb300_7 (e : Evidence) (i : Position) :
    review check_b22d08aeb300_7 e i = .listed ↔
    e.applies check_b22d08aeb300_7 i (words check_b22d08aeb300_7 i) = .yes ∧
    e.fact check_b22d08aeb300_7 i (words check_b22d08aeb300_7 i) = .yes :=
  positive_iff check_b22d08aeb300_7 e i
example : tests check_b22d08aeb300_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第六十八条（节选）　国家机关及其工作人员在优化营商环境工作中有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定落实对市场主体支持性政策措施的；（二）违法违规干预市场主体正常生产经营活动的；
按引导语核对前两项的归属
-/
def check_dbcf27b4b922_68 : Rule :=
  ⟨"国家机关及其工作人员在优化营商环境工作中有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定落实对市场主体支持性政策措施的", "违法违规干预市场主体正常生产经营活动的"⟩
theorem rule_dbcf27b4b922_68 (e : Evidence) (i : Position) :
    review check_dbcf27b4b922_68 e i = .listed ↔
    e.applies check_dbcf27b4b922_68 i (words check_dbcf27b4b922_68 i) = .yes ∧
    e.fact check_dbcf27b4b922_68 i (words check_dbcf27b4b922_68 i) = .yes :=
  positive_iff check_dbcf27b4b922_68 e i
example : tests check_dbcf27b4b922_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第十九条（节选）　通过本省审定的主要农作物品种出现下列情形之一的，经省级农作物品种审定委员会审核确认后撤销审定，由省人民政府农业农村主管部门发布公告，停止推广、销售：（一）在使用过程中出现不可克服的严重缺陷；（二）种性严重退化；
按引导语核对前两项的归属
-/
def check_013ccef456ad_19 : Rule :=
  ⟨"通过本省审定的主要农作物品种出现下列情形之一的，经省级农作物品种审定委员会审核确认后撤销审定，由省人民政府农业农村主管部门发布公告，停止推广、销售", .member, "在使用过程中出现不可克服的严重缺陷", "种性严重退化"⟩
theorem rule_013ccef456ad_19 (e : Evidence) (i : Position) :
    review check_013ccef456ad_19 e i = .listed ↔
    e.applies check_013ccef456ad_19 i (words check_013ccef456ad_19 i) = .yes ∧
    e.fact check_013ccef456ad_19 i (words check_013ccef456ad_19 i) = .yes :=
  positive_iff check_013ccef456ad_19 e i
example : tests check_013ccef456ad_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十一条（节选）　引种到本省的主要农作物品种出现下列情形之一，经省级农作物品种审定委员会审核不宜推广种植的，由省人民政府农业农村主管部门发布公告，停止推广、销售：（一）在使用过程中出现不可克服的严重缺陷；（二）种性严重退化；
按引导语核对前两项的归属
-/
def check_013ccef456ad_21 : Rule :=
  ⟨"引种到本省的主要农作物品种出现下列情形之一，经省级农作物品种审定委员会审核不宜推广种植的，由省人民政府农业农村主管部门发布公告，停止推广、销售", .member, "在使用过程中出现不可克服的严重缺陷", "种性严重退化"⟩
theorem rule_013ccef456ad_21 (e : Evidence) (i : Position) :
    review check_013ccef456ad_21 e i = .listed ↔
    e.applies check_013ccef456ad_21 i (words check_013ccef456ad_21 i) = .yes ∧
    e.fact check_013ccef456ad_21 i (words check_013ccef456ad_21 i) = .yes :=
  positive_iff check_013ccef456ad_21 e i
example : tests check_013ccef456ad_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十四条（节选）　下列情形不需要办理种子生产经营许可证：（一）只从事非主要农作物种子生产的；（二）农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换的；
按引导语核对前两项的归属
-/
def check_013ccef456ad_24 : Rule :=
  ⟨"下列情形不需要办理种子生产经营许可证", .member, "只从事非主要农作物种子生产的", "农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换的"⟩
theorem rule_013ccef456ad_24 (e : Evidence) (i : Position) :
    review check_013ccef456ad_24 e i = .listed ↔
    e.applies check_013ccef456ad_24 i (words check_013ccef456ad_24 i) = .yes ∧
    e.fact check_013ccef456ad_24 i (words check_013ccef456ad_24 i) = .yes :=
  positive_iff check_013ccef456ad_24 e i
example : tests check_013ccef456ad_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十八条（节选）　在历史文化名城、名镇、名村、名街保护范围内禁止下列活动：（一）修建损害传统格局和历史风貌的建筑物、构筑物或者其他设施；（二）损毁保护规划确定保护的建筑物、构筑物；
按引导语核对前两项禁止事项
-/
def check_de6d0d43c97f_28 : Rule :=
  ⟨"在历史文化名城、名镇、名村、名街保护范围内禁止下列活动", .ban, "修建损害传统格局和历史风貌的建筑物、构筑物或者其他设施", "损毁保护规划确定保护的建筑物、构筑物"⟩
theorem rule_de6d0d43c97f_28 (e : Evidence) (i : Position) :
    review check_de6d0d43c97f_28 e i = .prohibited ↔
    e.applies check_de6d0d43c97f_28 i (words check_de6d0d43c97f_28 i) = .yes ∧
    e.fact check_de6d0d43c97f_28 i (words check_de6d0d43c97f_28 i) = .yes :=
  positive_iff check_de6d0d43c97f_28 e i
example : tests check_de6d0d43c97f_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十八条（节选）　国家公园管理机构应当采取下列措施，对国家公园进行保护：（一）建立巡护体系，对资源、环境和干扰活动进行观察、记录，制止破坏资源、环境的行为；（二）建立监测体系，定期对国家公园的自然资源、人文资源和人类活动情况进行监测；
按引导语核对前两项义务
-/
def check_2a1f5f75a109_18 : Rule :=
  ⟨"国家公园管理机构应当采取下列措施，对国家公园进行保护", .must, "建立巡护体系，对资源、环境和干扰活动进行观察、记录，制止破坏资源、环境的行为", "建立监测体系，定期对国家公园的自然资源、人文资源和人类活动情况进行监测"⟩
theorem rule_2a1f5f75a109_18 (e : Evidence) (i : Position) :
    review check_2a1f5f75a109_18 e i = .fulfilled ↔
    e.applies check_2a1f5f75a109_18 i (words check_2a1f5f75a109_18 i) = .yes ∧
    e.fact check_2a1f5f75a109_18 i (words check_2a1f5f75a109_18 i) = .yes :=
  positive_iff check_2a1f5f75a109_18 e i
example : tests check_2a1f5f75a109_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第二十二条（节选）　游憩展示区、传统利用区内开展下列活动，应当经国家公园管理机构同意：（一）拍摄影视作品；（二）举办大型活动；
按引导语核对前两项的归属
-/
def check_2a1f5f75a109_22 : Rule :=
  ⟨"游憩展示区、传统利用区内开展下列活动，应当经国家公园管理机构同意", .member, "拍摄影视作品", "举办大型活动"⟩
theorem rule_2a1f5f75a109_22 (e : Evidence) (i : Position) :
    review check_2a1f5f75a109_22 e i = .listed ↔
    e.applies check_2a1f5f75a109_22 i (words check_2a1f5f75a109_22 i) = .yes ∧
    e.fact check_2a1f5f75a109_22 i (words check_2a1f5f75a109_22 i) = .yes :=
  positive_iff check_2a1f5f75a109_22 e i
example : tests check_2a1f5f75a109_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十九条（节选）　非农业建设经依法批准占用耕地的，应当按照下列规定开垦与所占用耕地数量和质量相当的耕地：（一）在国土空间规划确定的城市建设用地范围内占用耕地的，由县（市、区）人民政府负责；（二）在国土空间规划确定的村庄和集镇建设用地范围内占用耕地的，由县（市、区）人民政府、农村集体经济组织负责；
按引导语核对前两项的归属
-/
def check_05f6355fd45e_19 : Rule :=
  ⟨"非农业建设经依法批准占用耕地的，应当按照下列规定开垦与所占用耕地数量和质量相当的耕地", .member, "在国土空间规划确定的城市建设用地范围内占用耕地的，由县（市、区）人民政府负责", "在国土空间规划确定的村庄和集镇建设用地范围内占用耕地的，由县（市、区）人民政府、农村集体经济组织负责"⟩
theorem rule_05f6355fd45e_19 (e : Evidence) (i : Position) :
    review check_05f6355fd45e_19 e i = .listed ↔
    e.applies check_05f6355fd45e_19 i (words check_05f6355fd45e_19 i) = .yes ∧
    e.fact check_05f6355fd45e_19 i (words check_05f6355fd45e_19 i) = .yes :=
  positive_iff check_05f6355fd45e_19 e i
example : tests check_05f6355fd45e_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十四条（节选）　学生有下列情形，学生父母或者其他监护人应当及时告知学校：（一）有特异体质、特定疾病的；（二）心理状况异常的；
按引导语核对前两项的归属
-/
def check_97b28c9ae061_24 : Rule :=
  ⟨"学生有下列情形，学生父母或者其他监护人应当及时告知学校", .member, "有特异体质、特定疾病的", "心理状况异常的"⟩
theorem rule_97b28c9ae061_24 (e : Evidence) (i : Position) :
    review check_97b28c9ae061_24 e i = .listed ↔
    e.applies check_97b28c9ae061_24 i (words check_97b28c9ae061_24 i) = .yes ∧
    e.fact check_97b28c9ae061_24 i (words check_97b28c9ae061_24 i) = .yes :=
  positive_iff check_97b28c9ae061_24 e i
example : tests check_97b28c9ae061_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十六条（节选）　学校已尽到教育、管理职责，行为并无不当的，应当依法减轻或者免除其法律责任：（一）地震、雷击、台风、洪水等不可抗的自然因素造成的；（二）来自学校外部的突发性、偶发性侵害造成的；
按引导语核对前两项的归属
-/
def check_97b28c9ae061_46 : Rule :=
  ⟨"学校已尽到教育、管理职责，行为并无不当的，应当依法减轻或者免除其法律责任", .member, "地震、雷击、台风、洪水等不可抗的自然因素造成的", "来自学校外部的突发性、偶发性侵害造成的"⟩
theorem rule_97b28c9ae061_46 (e : Evidence) (i : Position) :
    review check_97b28c9ae061_46 e i = .listed ↔
    e.applies check_97b28c9ae061_46 i (words check_97b28c9ae061_46 i) = .yes ∧
    e.fact check_97b28c9ae061_46 i (words check_97b28c9ae061_46 i) = .yes :=
  positive_iff check_97b28c9ae061_46 e i
example : tests check_97b28c9ae061_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第十三条（节选）　生产经营单位应当建立健全下列制度：（一）安全生产责任制度；（二）安全生产例会制度；
按引导语核对前两项的归属
-/
def check_2f23ad7f1a9c_13 : Rule :=
  ⟨"生产经营单位应当建立健全下列制度", .member, "安全生产责任制度", "安全生产例会制度"⟩
theorem rule_2f23ad7f1a9c_13 (e : Evidence) (i : Position) :
    review check_2f23ad7f1a9c_13 e i = .listed ↔
    e.applies check_2f23ad7f1a9c_13 i (words check_2f23ad7f1a9c_13 i) = .yes ∧
    e.fact check_2f23ad7f1a9c_13 i (words check_2f23ad7f1a9c_13 i) = .yes :=
  positive_iff check_2f23ad7f1a9c_13 e i
example : tests check_2f23ad7f1a9c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第四条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规、规章和国家的政策，维护居民的合法权益，教育居民遵纪守法，自觉履行依法应尽的义务；（二）贯彻执行居民会议的决定、决议和居民公约；
按引导语核对前两项的归属
-/
def check_ec663dc1983d_4 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规、规章和国家的政策，维护居民的合法权益，教育居民遵纪守法，自觉履行依法应尽的义务", "贯彻执行居民会议的决定、决议和居民公约"⟩
theorem rule_ec663dc1983d_4 (e : Evidence) (i : Position) :
    review check_ec663dc1983d_4 e i = .listed ↔
    e.applies check_ec663dc1983d_4 i (words check_ec663dc1983d_4 i) = .yes ∧
    e.fact check_ec663dc1983d_4 i (words check_ec663dc1983d_4 i) = .yes :=
  positive_iff check_ec663dc1983d_4 e i
example : tests check_ec663dc1983d_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀；（二）教育未成年人崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识；
按引导语核对前两项的归属
-/
def check_d0a85bb772f3_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀", "教育未成年人崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识"⟩
theorem rule_d0a85bb772f3_12 (e : Evidence) (i : Position) :
    review check_d0a85bb772f3_12 e i = .listed ↔
    e.applies check_d0a85bb772f3_12 i (words check_d0a85bb772f3_12 i) = .yes ∧
    e.fact check_d0a85bb772f3_12 i (words check_d0a85bb772f3_12 i) = .yes :=
  positive_iff check_d0a85bb772f3_12 e i
example : tests check_d0a85bb772f3_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十条（节选）　生态保护核心区禁止下列行为：（一）新建排污口；（二）新建、扩建或者擅自改建建筑物、构筑物或者设施，符合本条例第十九条第一款规定的除外；
按引导语核对前两项禁止事项
-/
def check_825220ef7a38_20 : Rule :=
  ⟨"生态保护核心区禁止下列行为", .ban, "新建排污口", "新建、扩建或者擅自改建建筑物、构筑物或者设施，符合本条例第十九条第一款规定的除外"⟩
theorem rule_825220ef7a38_20 (e : Evidence) (i : Position) :
    review check_825220ef7a38_20 e i = .prohibited ↔
    e.applies check_825220ef7a38_20 i (words check_825220ef7a38_20 i) = .yes ∧
    e.fact check_825220ef7a38_20 i (words check_825220ef7a38_20 i) = .yes :=
  positive_iff check_825220ef7a38_20 e i
example : tests check_825220ef7a38_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第八条（节选）　有下列情形之一不适宜进行招标的，可以不招标：（一）涉及国家安全、国家秘密或者抢险救灾的；（二）利用扶贫资金实行以工代赈的；
按引导语核对前两项的归属
-/
def check_9f542fa7761f_8 : Rule :=
  ⟨"有下列情形之一不适宜进行招标的，可以不招标", .member, "涉及国家安全、国家秘密或者抢险救灾的", "利用扶贫资金实行以工代赈的"⟩
theorem rule_9f542fa7761f_8 (e : Evidence) (i : Position) :
    review check_9f542fa7761f_8 e i = .listed ↔
    e.applies check_9f542fa7761f_8 i (words check_9f542fa7761f_8 i) = .yes ∧
    e.fact check_9f542fa7761f_8 i (words check_9f542fa7761f_8 i) = .yes :=
  positive_iff check_9f542fa7761f_8 e i
example : tests check_9f542fa7761f_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第五十条（节选）　招标人、招标代理机构或者社会中介组织有下列行为之一的，由有关行政主管部门责令改正，予以警告，可以并处1万元以上10万元以下罚款：（一）自招标文件出售之日起至停止出售之日止，时间少于5日的；（二）通过发放招标文件谋取经济利益或者假借招标名义谋取不正当利益的；
按引导语核对前两项的归属
-/
def check_9f542fa7761f_50 : Rule :=
  ⟨"招标人、招标代理机构或者社会中介组织有下列行为之一的，由有关行政主管部门责令改正，予以警告，可以并处1万元以上10万元以下罚款", .member, "自招标文件出售之日起至停止出售之日止，时间少于5日的", "通过发放招标文件谋取经济利益或者假借招标名义谋取不正当利益的"⟩
theorem rule_9f542fa7761f_50 (e : Evidence) (i : Position) :
    review check_9f542fa7761f_50 e i = .listed ↔
    e.applies check_9f542fa7761f_50 i (words check_9f542fa7761f_50 i) = .yes ∧
    e.fact check_9f542fa7761f_50 i (words check_9f542fa7761f_50 i) = .yes :=
  positive_iff check_9f542fa7761f_50 e i
example : tests check_9f542fa7761f_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十条（节选）　生态保护核心区禁止下列行为：（一）新建、改建、扩建建（构）筑物或者设施，符合本条例第十九条规定的除外；（二）新建排污口；
按引导语核对前两项禁止事项
-/
def check_ca9129c41251_20 : Rule :=
  ⟨"生态保护核心区禁止下列行为", .ban, "新建、改建、扩建建（构）筑物或者设施，符合本条例第十九条规定的除外", "新建排污口"⟩
theorem rule_ca9129c41251_20 (e : Evidence) (i : Position) :
    review check_ca9129c41251_20 e i = .prohibited ↔
    e.applies check_ca9129c41251_20 i (words check_ca9129c41251_20 i) = .yes ∧
    e.fact check_ca9129c41251_20 i (words check_ca9129c41251_20 i) = .yes :=
  positive_iff check_ca9129c41251_20 e i
example : tests check_ca9129c41251_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十三条（节选）　保护区一般控制区内仅允许开展下列人为活动：（一）核心保护区允许开展的活动；（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
按引导语核对前两项的归属
-/
def check_073a43434952_23 : Rule :=
  ⟨"保护区一般控制区内仅允许开展下列人为活动", .member, "核心保护区允许开展的活动", "符合国土空间规划且无法避让的重要基础设施的建设、运行和维护"⟩
theorem rule_073a43434952_23 (e : Evidence) (i : Position) :
    review check_073a43434952_23 e i = .listed ↔
    e.applies check_073a43434952_23 i (words check_073a43434952_23 i) = .yes ∧
    e.fact check_073a43434952_23 i (words check_073a43434952_23 i) = .yes :=
  positive_iff check_073a43434952_23 e i
example : tests check_073a43434952_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十三条（节选）　一级保护区内禁止下列行为：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）向水体排放粪便、污水、废水、废液，倾倒固体废弃物；
按引导语核对前两项禁止事项
-/
def check_bd7f344690f6_13 : Rule :=
  ⟨"一级保护区内禁止下列行为", .ban, "新建、改建、扩建与供水设施和保护水源无关的建设项目", "向水体排放粪便、污水、废水、废液，倾倒固体废弃物"⟩
theorem rule_bd7f344690f6_13 (e : Evidence) (i : Position) :
    review check_bd7f344690f6_13 e i = .prohibited ↔
    e.applies check_bd7f344690f6_13 i (words check_bd7f344690f6_13 i) = .yes ∧
    e.fact check_bd7f344690f6_13 i (words check_bd7f344690f6_13 i) = .yes :=
  positive_iff check_bd7f344690f6_13 e i
example : tests check_bd7f344690f6_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十五条（节选）　城市生产生活垃圾及废弃物按照以下规定处理：（一）生活垃圾实现分类投放、收集、运输、利用和处置；（二）塑料购物袋、塑料包装物等塑料制品垃圾应当回收利用；
按引导语核对前两项的归属
-/
def check_9374027db797_35 : Rule :=
  ⟨"城市生产生活垃圾及废弃物按照以下规定处理", .member, "生活垃圾实现分类投放、收集、运输、利用和处置", "塑料购物袋、塑料包装物等塑料制品垃圾应当回收利用"⟩
theorem rule_9374027db797_35 (e : Evidence) (i : Position) :
    review check_9374027db797_35 e i = .listed ↔
    e.applies check_9374027db797_35 i (words check_9374027db797_35 i) = .yes ∧
    e.fact check_9374027db797_35 i (words check_9374027db797_35 i) = .yes :=
  positive_iff check_9374027db797_35 e i
example : tests check_9374027db797_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十条（节选）　国家机关的机构名称应当与机构规格相对应，其机构规格应当符合下列规定，但国家或者本省有特别规定的除外：（一）省级国家机关所属部门为厅局级或者副厅局级，其内设机构的规格为处级或者副处级。省级国家机关不设科级机构，但根据工作需要确需设科的，须报经省机构编制管理机关批准；（二）州（市）级国家机关所属部门为处级或者副处级，其内设机构的规格为科级或者副科级；
按引导语核对前两项的归属
-/
def check_9e3bf129cc3b_10 : Rule :=
  ⟨"国家机关的机构名称应当与机构规格相对应，其机构规格应当符合下列规定，但国家或者本省有特别规定的除外", .member, "省级国家机关所属部门为厅局级或者副厅局级，其内设机构的规格为处级或者副处级。省级国家机关不设科级机构，但根据工作需要确需设科的，须报经省机构编制管理机关批准", "州（市）级国家机关所属部门为处级或者副处级，其内设机构的规格为科级或者副科级"⟩
theorem rule_9e3bf129cc3b_10 (e : Evidence) (i : Position) :
    review check_9e3bf129cc3b_10 e i = .listed ↔
    e.applies check_9e3bf129cc3b_10 i (words check_9e3bf129cc3b_10 i) = .yes ∧
    e.fact check_9e3bf129cc3b_10 i (words check_9e3bf129cc3b_10 i) = .yes :=
  positive_iff check_9e3bf129cc3b_10 e i
example : tests check_9e3bf129cc3b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十六条（节选）　县级以上机构编制管理机关应当按照管理权限，对下列事项进行监督检查；必要时，可以会同监察机关和其他有关部门进行监督检查：（一）有关机构编制法律、法规及政策的贯彻实施情况；（二）上级批准的机构改革方案的实施情况；
按引导语核对前两项的归属
-/
def check_9e3bf129cc3b_36 : Rule :=
  ⟨"县级以上机构编制管理机关应当按照管理权限，对下列事项进行监督检查；必要时，可以会同监察机关和其他有关部门进行监督检查", .member, "有关机构编制法律、法规及政策的贯彻实施情况", "上级批准的机构改革方案的实施情况"⟩
theorem rule_9e3bf129cc3b_36 (e : Evidence) (i : Position) :
    review check_9e3bf129cc3b_36 e i = .listed ↔
    e.applies check_9e3bf129cc3b_36 i (words check_9e3bf129cc3b_36 i) = .yes ∧
    e.fact check_9e3bf129cc3b_36 i (words check_9e3bf129cc3b_36 i) = .yes :=
  positive_iff check_9e3bf129cc3b_36 e i
example : tests check_9e3bf129cc3b_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十七条（节选）　主任、副主任的当选人中有妇女的，委员的当选人按照得赞成票多少的顺序确定；主任、副主任的当选人中没有妇女的，委员的当选人按照下列方式确定:（一）有妇女获得过半数赞成票的，应当首先确定得赞成票最多的妇女当选，其他当选人按照得赞成票多少的顺序确定；（二）没有妇女获得过半数赞成票的，应当在委员的应选人数中确定1个名额另行选举妇女成员，其他当选人按照得赞成票多少的顺序确定。
按引导语核对前两项的归属
-/
def check_b17795a7fa49_27 : Rule :=
  ⟨"主任、副主任的当选人中有妇女的，委员的当选人按照得赞成票多少的顺序确定；主任、副主任的当选人中没有妇女的，委员的当选人按照下列方式确定", .member, "有妇女获得过半数赞成票的，应当首先确定得赞成票最多的妇女当选，其他当选人按照得赞成票多少的顺序确定", "没有妇女获得过半数赞成票的，应当在委员的应选人数中确定1个名额另行选举妇女成员，其他当选人按照得赞成票多少的顺序确定"⟩
theorem rule_b17795a7fa49_27 (e : Evidence) (i : Position) :
    review check_b17795a7fa49_27 e i = .listed ↔
    e.applies check_b17795a7fa49_27 i (words check_b17795a7fa49_27 i) = .yes ∧
    e.fact check_b17795a7fa49_27 i (words check_b17795a7fa49_27 i) = .yes :=
  positive_iff check_b17795a7fa49_27 e i
example : tests check_b17795a7fa49_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十一条（节选）　生态保护核心区禁止下列行为：（一）新建、改建、扩建建（构）筑物或者设施，符合本条例第二十条规定的除外；（二）填湖、围湖、围堰、造田造地、建鱼塘等侵占水体、缩小水面的行为；
按引导语核对前两项禁止事项
-/
def check_3987c82b6028_21 : Rule :=
  ⟨"生态保护核心区禁止下列行为", .ban, "新建、改建、扩建建（构）筑物或者设施，符合本条例第二十条规定的除外", "填湖、围湖、围堰、造田造地、建鱼塘等侵占水体、缩小水面的行为"⟩
theorem rule_3987c82b6028_21 (e : Evidence) (i : Position) :
    review check_3987c82b6028_21 e i = .prohibited ↔
    e.applies check_3987c82b6028_21 i (words check_3987c82b6028_21 i) = .yes ∧
    e.fact check_3987c82b6028_21 i (words check_3987c82b6028_21 i) = .yes :=
  positive_iff check_3987c82b6028_21 e i
example : tests check_3987c82b6028_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十五条（节选）　绿色发展区禁止下列行为：（一）新建、改建、扩建严重污染环境、破坏生态平衡和自然景观的项目；（二）开山、采石、挖砂、取土、毁林、毁草、挖树根等；
按引导语核对前两项禁止事项
-/
def check_3987c82b6028_25 : Rule :=
  ⟨"绿色发展区禁止下列行为", .ban, "新建、改建、扩建严重污染环境、破坏生态平衡和自然景观的项目", "开山、采石、挖砂、取土、毁林、毁草、挖树根等"⟩
theorem rule_3987c82b6028_25 (e : Evidence) (i : Position) :
    review check_3987c82b6028_25 e i = .prohibited ↔
    e.applies check_3987c82b6028_25 i (words check_3987c82b6028_25 i) = .yes ∧
    e.fact check_3987c82b6028_25 i (words check_3987c82b6028_25 i) = .yes :=
  positive_iff check_3987c82b6028_25 e i
example : tests check_3987c82b6028_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十六条（节选）　违反本条例规定，在生态保护核心区有下列行为之一的，由通海县人民政府湖泊管理机构予以处罚：（一）擅自新建、改建、扩建建（构）筑物或者设施的，责令限期拆除，逾期不拆除的，依法强制拆除；处5万元以上20万元以下罚款；（二）填湖、围湖、围堰、造田造地、建鱼塘等侵占水体、缩小水面的，责令停止违法行为，限期清除障碍、恢复原状或者采取其他补救措施，处2万元以上5万元以下罚款；
按引导语核对前两项的归属
-/
def check_3987c82b6028_66 : Rule :=
  ⟨"违反本条例规定，在生态保护核心区有下列行为之一的，由通海县人民政府湖泊管理机构予以处罚", .member, "擅自新建、改建、扩建建（构）筑物或者设施的，责令限期拆除，逾期不拆除的，依法强制拆除；处5万元以上20万元以下罚款", "填湖、围湖、围堰、造田造地、建鱼塘等侵占水体、缩小水面的，责令停止违法行为，限期清除障碍、恢复原状或者采取其他补救措施，处2万元以上5万元以下罚款"⟩
theorem rule_3987c82b6028_66 (e : Evidence) (i : Position) :
    review check_3987c82b6028_66 e i = .listed ↔
    e.applies check_3987c82b6028_66 i (words check_3987c82b6028_66 i) = .yes ∧
    e.fact check_3987c82b6028_66 i (words check_3987c82b6028_66 i) = .yes :=
  positive_iff check_3987c82b6028_66 e i
example : tests check_3987c82b6028_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十八条（节选）　违反本条例规定，在杞麓湖流域内有下列行为之一的，由通海县人民政府湖泊管理机构或者有关部门予以处罚：（一）新建、改建、扩建严重污染环境、破坏生态平衡和自然景观的项目的，由生态环境等主管部门依法查处；（二）开山、采石、挖砂、取土的，由自然资源或者水行政主管部门责令恢复原状，可以对单位处2000元以上1万元以下罚款，对个人处1000元以下罚款；毁林、毁草、挖树根的，依法赔偿损失，由林草主管部门责令补种毁坏株数、面积或者种植面积1倍以上3倍以下的林木、草地，可以处毁坏林木、草地价值1倍以上5倍以下罚款；
按引导语核对前两项的归属
-/
def check_3987c82b6028_68 : Rule :=
  ⟨"违反本条例规定，在杞麓湖流域内有下列行为之一的，由通海县人民政府湖泊管理机构或者有关部门予以处罚", .member, "新建、改建、扩建严重污染环境、破坏生态平衡和自然景观的项目的，由生态环境等主管部门依法查处", "开山、采石、挖砂、取土的，由自然资源或者水行政主管部门责令恢复原状，可以对单位处2000元以上1万元以下罚款，对个人处1000元以下罚款；毁林、毁草、挖树根的，依法赔偿损失，由林草主管部门责令补种毁坏株数、面积或者种植面积1倍以上3倍以下的林木、草地，可以处毁坏林木、草地价值1倍以上5倍以下罚款"⟩
theorem rule_3987c82b6028_68 (e : Evidence) (i : Position) :
    review check_3987c82b6028_68 e i = .listed ↔
    e.applies check_3987c82b6028_68 i (words check_3987c82b6028_68 i) = .yes ∧
    e.fact check_3987c82b6028_68 i (words check_3987c82b6028_68 i) = .yes :=
  positive_iff check_3987c82b6028_68 e i
example : tests check_3987c82b6028_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二十一条（节选）　禁止销售下列林木种子：（一）假、劣林木种子；（二）没有质量检验证书的林木种子；
按引导语核对前两项禁止事项
-/
def check_b940776861cd_21 : Rule :=
  ⟨"禁止销售下列林木种子", .ban, "假、劣林木种子", "没有质量检验证书的林木种子"⟩
theorem rule_b940776861cd_21 (e : Evidence) (i : Position) :
    review check_b940776861cd_21 e i = .prohibited ↔
    e.applies check_b940776861cd_21 i (words check_b940776861cd_21 i) = .yes ∧
    e.fact check_b940776861cd_21 i (words check_b940776861cd_21 i) = .yes :=
  positive_iff check_b940776861cd_21 e i
example : tests check_b940776861cd_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第四条（节选）　省人民政府负责机场管理工作的部门（以下简称省机场管理部门），履行下列保护职责：（一）宣传贯彻实施机场保护的法律、法规；（二）建立机场保护制度，制定保障安全的政策措施；
按引导语核对前两项义务
-/
def check_bbc689f75d0d_4 : Rule :=
  ⟨"省人民政府负责机场管理工作的部门（以下简称省机场管理部门），履行下列保护职责", .must, "宣传贯彻实施机场保护的法律、法规", "建立机场保护制度，制定保障安全的政策措施"⟩
theorem rule_bbc689f75d0d_4 (e : Evidence) (i : Position) :
    review check_bbc689f75d0d_4 e i = .fulfilled ↔
    e.applies check_bbc689f75d0d_4 i (words check_bbc689f75d0d_4 i) = .yes ∧
    e.fact check_bbc689f75d0d_4 i (words check_bbc689f75d0d_4 i) = .yes :=
  positive_iff check_bbc689f75d0d_4 e i
example : tests check_bbc689f75d0d_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第五条（节选）　有关人民政府承担机场管理工作的部门（以下简称有关机场管理部门），在本行政区域内履行下列保护职责：（一）宣传贯彻执行机场保护的有关法律、法规和相关政策措施；（二）组织编制和实施机场保护规划；
按引导语核对前两项义务
-/
def check_bbc689f75d0d_5 : Rule :=
  ⟨"有关人民政府承担机场管理工作的部门（以下简称有关机场管理部门），在本行政区域内履行下列保护职责", .must, "宣传贯彻执行机场保护的有关法律、法规和相关政策措施", "组织编制和实施机场保护规划"⟩
theorem rule_bbc689f75d0d_5 (e : Evidence) (i : Position) :
    review check_bbc689f75d0d_5 e i = .fulfilled ↔
    e.applies check_bbc689f75d0d_5 i (words check_bbc689f75d0d_5 i) = .yes ∧
    e.fact check_bbc689f75d0d_5 i (words check_bbc689f75d0d_5 i) = .yes :=
  positive_iff check_bbc689f75d0d_5 e i
example : tests check_bbc689f75d0d_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二十七条（节选）　水利工程保护范围按照下列标准划定：（一）水库库区管理范围外延100米至300米。（二）大型水库主坝和副坝管理范围外延300米；中型水库大坝管理范围外延200米；小型水库大坝管理范围外延100米；溢洪道、泄水（涵）闸、消力池等附属建筑物管理范围外延50米至200米。
按引导语核对前两项的归属
-/
def check_9b95c1a0a03f_27 : Rule :=
  ⟨"水利工程保护范围按照下列标准划定", .member, "水库库区管理范围外延100米至300米", "大型水库主坝和副坝管理范围外延300米；中型水库大坝管理范围外延200米；小型水库大坝管理范围外延100米；溢洪道、泄水（涵）闸、消力池等附属建筑物管理范围外延50米至200米"⟩
theorem rule_9b95c1a0a03f_27 (e : Evidence) (i : Position) :
    review check_9b95c1a0a03f_27 e i = .listed ↔
    e.applies check_9b95c1a0a03f_27 i (words check_9b95c1a0a03f_27 i) = .yes ∧
    e.fact check_9b95c1a0a03f_27 i (words check_9b95c1a0a03f_27 i) = .yes :=
  positive_iff check_9b95c1a0a03f_27 e i
example : tests check_9b95c1a0a03f_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第六条（节选）　在国家基本水文测站覆盖的区域，确需设立专用水文测站的，应当符合下列规定之一：（一）总库容在1000万立方米以上的大中型水库；（二）总装机容量在5万千瓦以上的大中型水电站；
按引导语核对前两项的归属
-/
def check_233b9ca539c8_6 : Rule :=
  ⟨"在国家基本水文测站覆盖的区域，确需设立专用水文测站的，应当符合下列规定之一", .member, "总库容在1000万立方米以上的大中型水库", "总装机容量在5万千瓦以上的大中型水电站"⟩
theorem rule_233b9ca539c8_6 (e : Evidence) (i : Position) :
    review check_233b9ca539c8_6 e i = .listed ↔
    e.applies check_233b9ca539c8_6 i (words check_233b9ca539c8_6 i) = .yes ∧
    e.fact check_233b9ca539c8_6 i (words check_233b9ca539c8_6 i) = .yes :=
  positive_iff check_233b9ca539c8_6 e i
example : tests check_233b9ca539c8_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二十二条（节选）　申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_88ed7bdd31cf_22 : Rule :=
  ⟨"申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_88ed7bdd31cf_22 (e : Evidence) (i : Position) :
    review check_88ed7bdd31cf_22 e i = .listed ↔
    e.applies check_88ed7bdd31cf_22 i (words check_88ed7bdd31cf_22 i) = .yes ∧
    e.fact check_88ed7bdd31cf_22 i (words check_88ed7bdd31cf_22 i) = .yes :=
  positive_iff check_88ed7bdd31cf_22 e i
example : tests check_88ed7bdd31cf_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十二条（节选）　违反本条例规定的，由泸沽湖管理机构或者有关部门予以处罚：（一）在生态保护核心区擅自新建、改建、扩建建（构）筑物或者设施的，责令停止建设，限期拆除，逾期不拆除的，依法强制拆除，所需费用由违法单位或者个人承担，并处50万元以上100万元以下罚款；（二）在生态保护核心区填湖、围湖、建鱼塘等非法侵占河湖水域，或者违法利用、占用河湖岸线的，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款；
按引导语核对前两项的归属
-/
def check_73344a18beca_72 : Rule :=
  ⟨"违反本条例规定的，由泸沽湖管理机构或者有关部门予以处罚", .member, "在生态保护核心区擅自新建、改建、扩建建（构）筑物或者设施的，责令停止建设，限期拆除，逾期不拆除的，依法强制拆除，所需费用由违法单位或者个人承担，并处50万元以上100万元以下罚款", "在生态保护核心区填湖、围湖、建鱼塘等非法侵占河湖水域，或者违法利用、占用河湖岸线的，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款"⟩
theorem rule_73344a18beca_72 (e : Evidence) (i : Position) :
    review check_73344a18beca_72 e i = .listed ↔
    e.applies check_73344a18beca_72 i (words check_73344a18beca_72 i) = .yes ∧
    e.fact check_73344a18beca_72 i (words check_73344a18beca_72 i) = .yes :=
  positive_iff check_73344a18beca_72 e i
example : tests check_73344a18beca_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第三十一条（节选）　公安机关等政府有关部门、流动人口服务管理机构及其工作人员有下列行为之一的，对负责的主管人员和其他直接责任人员，视情节轻重，由其上级主管部门或者所在单位给予处分；构成犯罪的，依法追究刑事责任：（一）对流动人口申报居住登记或者申领《云南省居住证》不依法办理的；（二）违反规定向流动人口收取费用的；
按引导语核对前两项的归属
-/
def check_9b5ad3b45515_31 : Rule :=
  ⟨"公安机关等政府有关部门、流动人口服务管理机构及其工作人员有下列行为之一的，对负责的主管人员和其他直接责任人员，视情节轻重，由其上级主管部门或者所在单位给予处分；构成犯罪的，依法追究刑事责任", .member, "对流动人口申报居住登记或者申领《云南省居住证》不依法办理的", "违反规定向流动人口收取费用的"⟩
theorem rule_9b5ad3b45515_31 (e : Evidence) (i : Position) :
    review check_9b5ad3b45515_31 e i = .listed ↔
    e.applies check_9b5ad3b45515_31 i (words check_9b5ad3b45515_31 i) = .yes ∧
    e.fact check_9b5ad3b45515_31 i (words check_9b5ad3b45515_31 i) = .yes :=
  positive_iff check_9b5ad3b45515_31 e i
example : tests check_9b5ad3b45515_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第七条（节选）　经营者向消费者提供商品或者服务，不得有下列情形：（一）雇佣、指使他人或者与他人合谋进行欺骗性的销售或者服务诱导；（二）作虚假的现场演示、说明或者以虚假的有奖销售、还本销售等方式销售商品；
按引导语核对前两项禁止事项
-/
def check_213c6e873c81_7 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，不得有下列情形", .ban, "雇佣、指使他人或者与他人合谋进行欺骗性的销售或者服务诱导", "作虚假的现场演示、说明或者以虚假的有奖销售、还本销售等方式销售商品"⟩
theorem rule_213c6e873c81_7 (e : Evidence) (i : Position) :
    review check_213c6e873c81_7 e i = .prohibited ↔
    e.applies check_213c6e873c81_7 i (words check_213c6e873c81_7 i) = .yes ∧
    e.fact check_213c6e873c81_7 i (words check_213c6e873c81_7 i) = .yes :=
  positive_iff check_213c6e873c81_7 e i
example : tests check_213c6e873c81_7 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第五十条（节选）　有下列情形之一的，处警告或者5000元以下罚款：（一）未按照公安机关或者消防救援机构的要求保护火灾现场、协助火灾事故调查或者隐瞒、谎报火灾损失、不如实提供火灾有关情况的；（二）供水、供电、供气、通信、医疗救护、交通运输、生态环境、气象等单位拒绝接受火场指挥员指挥调动，不协助灭火救援的；
按引导语核对前两项的归属
-/
def check_0495550ab552_50 : Rule :=
  ⟨"有下列情形之一的，处警告或者5000元以下罚款", .member, "未按照公安机关或者消防救援机构的要求保护火灾现场、协助火灾事故调查或者隐瞒、谎报火灾损失、不如实提供火灾有关情况的", "供水、供电、供气、通信、医疗救护、交通运输、生态环境、气象等单位拒绝接受火场指挥员指挥调动，不协助灭火救援的"⟩
theorem rule_0495550ab552_50 (e : Evidence) (i : Position) :
    review check_0495550ab552_50 e i = .listed ↔
    e.applies check_0495550ab552_50 i (words check_0495550ab552_50 i) = .yes ∧
    e.fact check_0495550ab552_50 i (words check_0495550ab552_50 i) = .yes :=
  positive_iff check_0495550ab552_50 e i
example : tests check_0495550ab552_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十五条（节选）　生态保护缓冲区禁止下列行为：（一）新建、改建、扩建工业项目；（二）新建、改建、扩建商品住宅、宾馆、酒店等商业性质的开发项目，新建房屋开展民宿；
按引导语核对前两项禁止事项
-/
def check_d6c95ee6fdca_25 : Rule :=
  ⟨"生态保护缓冲区禁止下列行为", .ban, "新建、改建、扩建工业项目", "新建、改建、扩建商品住宅、宾馆、酒店等商业性质的开发项目，新建房屋开展民宿"⟩
theorem rule_d6c95ee6fdca_25 (e : Evidence) (i : Position) :
    review check_d6c95ee6fdca_25 e i = .prohibited ↔
    e.applies check_d6c95ee6fdca_25 i (words check_d6c95ee6fdca_25 i) = .yes ∧
    e.fact check_d6c95ee6fdca_25 i (words check_d6c95ee6fdca_25 i) = .yes :=
  positive_iff check_d6c95ee6fdca_25 e i
example : tests check_d6c95ee6fdca_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十七条（节选）　绿色发展区禁止下列行为：（一）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物。（二）未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水；
按引导语核对前两项禁止事项
-/
def check_d6c95ee6fdca_27 : Rule :=
  ⟨"绿色发展区禁止下列行为", .ban, "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物", "未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水"⟩
theorem rule_d6c95ee6fdca_27 (e : Evidence) (i : Position) :
    review check_d6c95ee6fdca_27 e i = .prohibited ↔
    e.applies check_d6c95ee6fdca_27 i (words check_d6c95ee6fdca_27 i) = .yes ∧
    e.fact check_d6c95ee6fdca_27 i (words check_d6c95ee6fdca_27 i) = .yes :=
  positive_iff check_d6c95ee6fdca_27 e i
example : tests check_d6c95ee6fdca_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第三条（节选）　澄江化石地的保护范围划分为两级保护区：（一）一级保护区为联合国世界遗产委员会列入《世界遗产名录》的遗产地，面积为5.12平方公里；（二）二级保护区为遗产地以外的缓冲区，面积为2.2平方公里。
按引导语核对前两项的归属
-/
def check_f3783eef4937_3 : Rule :=
  ⟨"澄江化石地的保护范围划分为两级保护区", .member, "一级保护区为联合国世界遗产委员会列入《世界遗产名录》的遗产地，面积为5.12平方公里", "二级保护区为遗产地以外的缓冲区，面积为2.2平方公里"⟩
theorem rule_f3783eef4937_3 (e : Evidence) (i : Position) :
    review check_f3783eef4937_3 e i = .listed ↔
    e.applies check_f3783eef4937_3 i (words check_f3783eef4937_3 i) = .yes ∧
    e.fact check_f3783eef4937_3 i (words check_f3783eef4937_3 i) = .yes :=
  positive_iff check_f3783eef4937_3 e i
example : tests check_f3783eef4937_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第六十一条（节选）　本条例下列用语的含义：（一）燃气设施，是指燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、用户专有燃气设施、建筑区划红线内用户专有燃气设施以外的燃气设施等。（二）居民用户专有燃气设施，使用管道燃气且燃气计量表安装在户内时是指燃气计量表后的燃气设施，燃气计量表安装在户外时是指燃气管道进户后墙内侧的燃气设施（含连接管、燃气燃烧器具等）；使用瓶装燃气的是指气瓶角阀后燃气设施（含减压阀、连接软管、燃气燃烧器具等）。
按引导语核对前两项的归属
-/
def check_945afbc0a546_61 : Rule :=
  ⟨"本条例下列用语的含义", .member, "燃气设施，是指燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、用户专有燃气设施、建筑区划红线内用户专有燃气设施以外的燃气设施等", "居民用户专有燃气设施，使用管道燃气且燃气计量表安装在户内时是指燃气计量表后的燃气设施，燃气计量表安装在户外时是指燃气管道进户后墙内侧的燃气设施（含连接管、燃气燃烧器具等）；使用瓶装燃气的是指气瓶角阀后燃气设施（含减压阀、连接软管、燃气燃烧器具等）"⟩
theorem rule_945afbc0a546_61 (e : Evidence) (i : Position) :
    review check_945afbc0a546_61 e i = .listed ↔
    e.applies check_945afbc0a546_61 i (words check_945afbc0a546_61 i) = .yes ∧
    e.fact check_945afbc0a546_61 i (words check_945afbc0a546_61 i) = .yes :=
  positive_iff check_945afbc0a546_61 e i
example : tests check_945afbc0a546_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三十五条（节选）　各级人民政府和负有生物多样性保护管理职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）应当编制生物多样性保护规划或者计划没有编制，或者在编制中弄虚作假的；（二）擅自变更生物多样性保护规划或者计划的；
按引导语核对前两项的归属
-/
def check_79a220f59bf1_35 : Rule :=
  ⟨"各级人民政府和负有生物多样性保护管理职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "应当编制生物多样性保护规划或者计划没有编制，或者在编制中弄虚作假的", "擅自变更生物多样性保护规划或者计划的"⟩
theorem rule_79a220f59bf1_35 (e : Evidence) (i : Position) :
    review check_79a220f59bf1_35 e i = .listed ↔
    e.applies check_79a220f59bf1_35 i (words check_79a220f59bf1_35 i) = .yes ∧
    e.fact check_79a220f59bf1_35 i (words check_79a220f59bf1_35 i) = .yes :=
  positive_iff check_79a220f59bf1_35 e i
example : tests check_79a220f59bf1_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第八条（节选）　电力行政主管部门在电力设施保护工作中的主要职责是：（一）宣传、贯彻电力设施保护法律、法规、规章；（二）依法履行对电力设施保护的管理职责，监督电力设施产权人设立电力设施保护标志，依法公告电力设施保护区；
按引导语核对前两项义务
-/
def check_b5cedd6ce132_8 : Rule :=
  ⟨"电力行政主管部门在电力设施保护工作中的主要职责是", .must, "宣传、贯彻电力设施保护法律、法规、规章", "依法履行对电力设施保护的管理职责，监督电力设施产权人设立电力设施保护标志，依法公告电力设施保护区"⟩
theorem rule_b5cedd6ce132_8 (e : Evidence) (i : Position) :
    review check_b5cedd6ce132_8 e i = .fulfilled ↔
    e.applies check_b5cedd6ce132_8 i (words check_b5cedd6ce132_8 i) = .yes ∧
    e.fact check_b5cedd6ce132_8 i (words check_b5cedd6ce132_8 i) = .yes :=
  positive_iff check_b5cedd6ce132_8 e i
example : tests check_b5cedd6ce132_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第二十五条（节选）　在发电厂、变电站、换流站、开关站等厂、站保护区内，任何单位和个人不得进行下列活动：（一）堆放杂物、擅自搭建建筑物、构筑物；（二）开挖坑渠；
按引导语核对前两项禁止事项
-/
def check_b5cedd6ce132_25 : Rule :=
  ⟨"在发电厂、变电站、换流站、开关站等厂、站保护区内，任何单位和个人不得进行下列活动", .ban, "堆放杂物、擅自搭建建筑物、构筑物", "开挖坑渠"⟩
theorem rule_b5cedd6ce132_25 (e : Evidence) (i : Position) :
    review check_b5cedd6ce132_25 e i = .prohibited ↔
    e.applies check_b5cedd6ce132_25 i (words check_b5cedd6ce132_25 i) = .yes ∧
    e.fact check_b5cedd6ce132_25 i (words check_b5cedd6ce132_25 i) = .yes :=
  positive_iff check_b5cedd6ce132_25 e i
example : tests check_b5cedd6ce132_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十二条（节选）　县级以上红十字会财产的主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_73c3d006b287_22 : Rule :=
  ⟨"县级以上红十字会财产的主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_73c3d006b287_22 (e : Evidence) (i : Position) :
    review check_73c3d006b287_22 e i = .listed ↔
    e.applies check_73c3d006b287_22 i (words check_73c3d006b287_22 i) = .yes ∧
    e.fact check_73c3d006b287_22 i (words check_73c3d006b287_22 i) = .yes :=
  positive_iff check_73c3d006b287_22 e i
example : tests check_73c3d006b287_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第四十三条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）阻碍红十字会工作人员依法履行救援、救助、救护职责的；（二）编造、发布、传播虚假信息，损害红十字会名誉的；
按引导语核对前两项的归属
-/
def check_73c3d006b287_43 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍红十字会工作人员依法履行救援、救助、救护职责的", "编造、发布、传播虚假信息，损害红十字会名誉的"⟩
theorem rule_73c3d006b287_43 (e : Evidence) (i : Position) :
    review check_73c3d006b287_43 e i = .listed ↔
    e.applies check_73c3d006b287_43 i (words check_73c3d006b287_43 i) = .yes ∧
    e.fact check_73c3d006b287_43 i (words check_73c3d006b287_43 i) = .yes :=
  positive_iff check_73c3d006b287_43 e i
example : tests check_73c3d006b287_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十一条（节选）　主要来源为：（一）财政拨款；（二）按规定征收的育林费；
按引导语核对前两项的归属
-/
def check_7b28f62dd237_21 : Rule :=
  ⟨"主要来源为", .member, "财政拨款", "按规定征收的育林费"⟩
theorem rule_7b28f62dd237_21 (e : Evidence) (i : Position) :
    review check_7b28f62dd237_21 e i = .listed ↔
    e.applies check_7b28f62dd237_21 i (words check_7b28f62dd237_21 i) = .yes ∧
    e.fact check_7b28f62dd237_21 i (words check_7b28f62dd237_21 i) = .yes :=
  positive_iff check_7b28f62dd237_21 e i
example : tests check_7b28f62dd237_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第十四条（节选）　职工在试用期内或者用人单位有下列情形之一的，可以随时向用人单位提出解除劳动人事关系：（一）拒不与职工签订劳动人事合同的；（二）未按照法律、法规、规章的规定或者劳动人事合同的约定提供劳动条件或者支付劳动报酬的；
按引导语核对前两项的归属
-/
def check_64f566872831_14 : Rule :=
  ⟨"职工在试用期内或者用人单位有下列情形之一的，可以随时向用人单位提出解除劳动人事关系", .member, "拒不与职工签订劳动人事合同的", "未按照法律、法规、规章的规定或者劳动人事合同的约定提供劳动条件或者支付劳动报酬的"⟩
theorem rule_64f566872831_14 (e : Evidence) (i : Position) :
    review check_64f566872831_14 e i = .listed ↔
    e.applies check_64f566872831_14 i (words check_64f566872831_14 i) = .yes ∧
    e.fact check_64f566872831_14 i (words check_64f566872831_14 i) = .yes :=
  positive_iff check_64f566872831_14 e i
example : tests check_64f566872831_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十七条（节选）　自然保护区的建设和管理经费来源：（一）本省县级以上人民政府批准建立的自然保护区，按自然保护区的级别列入同级人民政府的财政预算；（二）国内外团体、个人捐赠；
按引导语核对前两项的归属
-/
def check_8c9a3280ebba_17 : Rule :=
  ⟨"自然保护区的建设和管理经费来源", .member, "本省县级以上人民政府批准建立的自然保护区，按自然保护区的级别列入同级人民政府的财政预算", "国内外团体、个人捐赠"⟩
theorem rule_8c9a3280ebba_17 (e : Evidence) (i : Position) :
    review check_8c9a3280ebba_17 e i = .listed ↔
    e.applies check_8c9a3280ebba_17 i (words check_8c9a3280ebba_17 i) = .yes ∧
    e.fact check_8c9a3280ebba_17 i (words check_8c9a3280ebba_17 i) = .yes :=
  positive_iff check_8c9a3280ebba_17 e i
example : tests check_8c9a3280ebba_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第八条（节选）　在节约用水工作中做出下列突出贡献之一的单位和个人，县级以上人民政府应当给予表彰和奖励：（一）研究和推广节水技术、工艺、设备、产品有重大成果的；（二）开展节水公益宣传其效果社会公认的；
按引导语核对前两项的归属
-/
def check_61bb90e5f8bb_8 : Rule :=
  ⟨"在节约用水工作中做出下列突出贡献之一的单位和个人，县级以上人民政府应当给予表彰和奖励", .member, "研究和推广节水技术、工艺、设备、产品有重大成果的", "开展节水公益宣传其效果社会公认的"⟩
theorem rule_61bb90e5f8bb_8 (e : Evidence) (i : Position) :
    review check_61bb90e5f8bb_8 e i = .listed ↔
    e.applies check_61bb90e5f8bb_8 i (words check_61bb90e5f8bb_8 i) = .yes ∧
    e.fact check_61bb90e5f8bb_8 i (words check_61bb90e5f8bb_8 i) = .yes :=
  positive_iff check_61bb90e5f8bb_8 e i
example : tests check_61bb90e5f8bb_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第四十一条（节选）　禁止发布下列情形的药品广告：（一）未取得药品批准文号、药品广告批准文号的；（二）内容与药品说明书不符的；
按引导语核对前两项禁止事项
-/
def check_517a249f2352_41 : Rule :=
  ⟨"禁止发布下列情形的药品广告", .ban, "未取得药品批准文号、药品广告批准文号的", "内容与药品说明书不符的"⟩
theorem rule_517a249f2352_41 (e : Evidence) (i : Position) :
    review check_517a249f2352_41 e i = .prohibited ↔
    e.applies check_517a249f2352_41 i (words check_517a249f2352_41 i) = .yes ∧
    e.fact check_517a249f2352_41 i (words check_517a249f2352_41 i) = .yes :=
  positive_iff check_517a249f2352_41 e i
example : tests check_517a249f2352_41 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第十五条（节选）　行政机关和行政执法人员有下列情形之一的，由上级人民政府或者所属部门分别不同情况，予以通报批评、责令进行教育整顿、收缴执法证件或者依法追究相应的行政责任；涉嫌犯罪的，移送司法机关依法处理：（一）利用行政执法权为本单位或者个人谋取私利的；（二）失职、越权、滥用职权的；
按引导语核对前两项的归属
-/
def check_c082dad216e7_15 : Rule :=
  ⟨"行政机关和行政执法人员有下列情形之一的，由上级人民政府或者所属部门分别不同情况，予以通报批评、责令进行教育整顿、收缴执法证件或者依法追究相应的行政责任；涉嫌犯罪的，移送司法机关依法处理", .member, "利用行政执法权为本单位或者个人谋取私利的", "失职、越权、滥用职权的"⟩
theorem rule_c082dad216e7_15 (e : Evidence) (i : Position) :
    review check_c082dad216e7_15 e i = .listed ↔
    e.applies check_c082dad216e7_15 i (words check_c082dad216e7_15 i) = .yes ∧
    e.fact check_c082dad216e7_15 i (words check_c082dad216e7_15 i) = .yes :=
  positive_iff check_c082dad216e7_15 e i
example : tests check_c082dad216e7_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十六条（节选）　绿色发展区禁止下列行为：（一）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物；（二）未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水；
按引导语核对前两项禁止事项
-/
def check_a6c1c93fcfac_26 : Rule :=
  ⟨"绿色发展区禁止下列行为", .ban, "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物", "未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水"⟩
theorem rule_a6c1c93fcfac_26 (e : Evidence) (i : Position) :
    review check_a6c1c93fcfac_26 e i = .prohibited ↔
    e.applies check_a6c1c93fcfac_26 i (words check_a6c1c93fcfac_26 i) = .yes ∧
    e.fact check_a6c1c93fcfac_26 i (words check_a6c1c93fcfac_26 i) = .yes :=
  positive_iff check_a6c1c93fcfac_26 e i
example : tests check_a6c1c93fcfac_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十二条（节选）　本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟、饮酒；（二）多次旷课、逃学；
按引导语核对前两项的归属
-/
def check_ad2cf94bfbcd_22 : Rule :=
  ⟨"本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为", .member, "吸烟、饮酒", "多次旷课、逃学"⟩
theorem rule_ad2cf94bfbcd_22 (e : Evidence) (i : Position) :
    review check_ad2cf94bfbcd_22 e i = .listed ↔
    e.applies check_ad2cf94bfbcd_22 i (words check_ad2cf94bfbcd_22 i) = .yes ∧
    e.fact check_ad2cf94bfbcd_22 i (words check_ad2cf94bfbcd_22 i) = .yes :=
  positive_iff check_ad2cf94bfbcd_22 e i
example : tests check_ad2cf94bfbcd_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十三条（节选）　未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；（二）多次实施严重危害社会行为；
按引导语核对前两项的归属
-/
def check_ad2cf94bfbcd_33 : Rule :=
  ⟨"未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育", .member, "实施严重危害社会的行为，情节恶劣或者造成严重后果", "多次实施严重危害社会行为"⟩
theorem rule_ad2cf94bfbcd_33 (e : Evidence) (i : Position) :
    review check_ad2cf94bfbcd_33 e i = .listed ↔
    e.applies check_ad2cf94bfbcd_33 i (words check_ad2cf94bfbcd_33 i) = .yes ∧
    e.fact check_ad2cf94bfbcd_33 i (words check_ad2cf94bfbcd_33 i) = .yes :=
  positive_iff check_ad2cf94bfbcd_33 e i
example : tests check_ad2cf94bfbcd_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
