import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十九条（节选）　市、县级人民政府应当加强陶瓷知识产权保护，构建陶瓷知识产权服务体系，加大创新性制瓷工艺、技艺和器型设计等方面专利权、著作权等知识产权的保护力度，推动唐山骨质瓷国家地理标志产品保护示范区建设。
并列四项任务
-/
def check_138f7bc1137a_19 : Rule := ⟨"市、县级人民政府", "加强陶瓷知识产权保护", "构建陶瓷知识产权服务体系", ["加大创新性制瓷工艺、技艺和器型设计等方面专利权、著作权等知识产权的保护力度", "推动唐山骨质瓷国家地理标志产品保护示范区建设"]⟩
theorem rule_138f7bc1137a_19 (x : Record) :
    review check_138f7bc1137a_19 x = .missing ↔ gap check_138f7bc1137a_19 x :=
  missing_iff check_138f7bc1137a_19 x
example : tests check_138f7bc1137a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十条（节选）　市、县级人民政府应当加强对陶瓷品牌、地理标志的保护、扶持、宣传、推广和应用，提升唐山陶瓷、唐山骨质瓷等品牌知名度和影响力。
并列两项任务
-/
def check_138f7bc1137a_20 : Rule := ⟨"市、县级人民政府", "加强对陶瓷品牌、地理标志的保护、扶持、宣传、推广和应用", "提升唐山陶瓷、唐山骨质瓷等品牌知名度和影响力", []⟩
theorem rule_138f7bc1137a_20 (x : Record) :
    review check_138f7bc1137a_20 x = .missing ↔ gap check_138f7bc1137a_20 x :=
  missing_iff check_138f7bc1137a_20 x
example : tests check_138f7bc1137a_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十一条（节选）　市、县级人民政府应当推动新一代信息技术与陶瓷产业融合发展，支持陶瓷龙头企业应用物联网、云计算、大数据和人工智能等新技术，推广普及智能化、自动化的先进设备和应用场景，建设智能工厂、共享工厂和共享平台，提升设计、生产、管理和服务等各环节的数字化、智能化水平；
并列五项任务
-/
def check_138f7bc1137a_21 : Rule := ⟨"市、县级人民政府", "推动新一代信息技术与陶瓷产业融合发展", "支持陶瓷龙头企业应用物联网、云计算、大数据和人工智能等新技术", ["推广普及智能化、自动化的先进设备和应用场景", "建设智能工厂、共享工厂和共享平台", "提升设计、生产、管理和服务等各环节的数字化、智能化水平"]⟩
theorem rule_138f7bc1137a_21 (x : Record) :
    review check_138f7bc1137a_21 x = .missing ↔ gap check_138f7bc1137a_21 x :=
  missing_iff check_138f7bc1137a_21 x
example : tests check_138f7bc1137a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十三条（节选）　市、县级人民政府应当发挥陶瓷产业优势，吸引国内外陶瓷企业在本市设立企业总部和功能性机构；
并列两项任务
-/
def check_138f7bc1137a_23 : Rule := ⟨"市、县级人民政府", "发挥陶瓷产业优势", "吸引国内外陶瓷企业在本市设立企业总部和功能性机构", []⟩
theorem rule_138f7bc1137a_23 (x : Record) :
    review check_138f7bc1137a_23 x = .missing ↔ gap check_138f7bc1137a_23 x :=
  missing_iff check_138f7bc1137a_23 x
example : tests check_138f7bc1137a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三十三条（节选）　市、县级人民政府应当建立与陶瓷产业发展需要相匹配的人才激励机制，加强高层次、高技能人才的培养和引进，支持高层次、高技能人才在企业、科创平台和高等学校、职业学校、科研机构之间双岗互聘。
并列三项任务
-/
def check_138f7bc1137a_33 : Rule := ⟨"市、县级人民政府", "建立与陶瓷产业发展需要相匹配的人才激励机制", "加强高层次、高技能人才的培养和引进", ["支持高层次、高技能人才在企业、科创平台和高等学校、职业学校、科研机构之间双岗互聘"]⟩
theorem rule_138f7bc1137a_33 (x : Record) :
    review check_138f7bc1137a_33 x = .missing ↔ gap check_138f7bc1137a_33 x :=
  missing_iff check_138f7bc1137a_33 x
example : tests check_138f7bc1137a_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第四条（节选）　金融监管、税务、海事、海关、边检、民航、邮政等驻唐单位应当依法履行中国（河北）自由贸易试验区曹妃甸片区的监管职责，协助争取上级对口部门支持，推进有关制度创新措施落实。
并列三项任务
-/
def check_e0e297951f33_4 : Rule := ⟨"金融监管、税务、海事、海关、边检、民航、邮政等驻唐单位", "依法履行中国（河北）自由贸易试验区曹妃甸片区的监管职责", "协助争取上级对口部门支持", ["推进有关制度创新措施落实"]⟩
theorem rule_e0e297951f33_4 (x : Record) :
    review check_e0e297951f33_4 x = .missing ↔ gap check_e0e297951f33_4 x :=
  missing_iff check_e0e297951f33_4 x
example : tests check_e0e297951f33_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十六条（节选）　监察机关应当加强对公职人员推动优化营商环境工作的监督，依法查处违法行使职权损害营商环境的行为。
并列两项任务
-/
def check_e0e297951f33_26 : Rule := ⟨"监察机关", "加强对公职人员推动优化营商环境工作的监督", "依法查处违法行使职权损害营商环境的行为", []⟩
theorem rule_e0e297951f33_26 (x : Record) :
    review check_e0e297951f33_26 x = .missing ↔ gap check_e0e297951f33_26 x :=
  missing_iff check_e0e297951f33_26 x
example : tests check_e0e297951f33_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十三条（节选）　市、县级人民政府应当推动本地区旅游综合接待体系建设，推广旅游业国家标准和行业标准，建立符合全域旅游发展要求的地方旅游标准化体系，运用标准化方式组织建设、经营、管理和服务。
并列四项任务
-/
def check_7d91180beef9_33 : Rule := ⟨"市、县级人民政府", "推动本地区旅游综合接待体系建设", "推广旅游业国家标准和行业标准", ["建立符合全域旅游发展要求的地方旅游标准化体系", "运用标准化方式组织建设、经营、管理和服务"]⟩
theorem rule_7d91180beef9_33 (x : Record) :
    review check_7d91180beef9_33 x = .missing ↔ gap check_7d91180beef9_33 x :=
  missing_iff check_7d91180beef9_33 x
example : tests check_7d91180beef9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十二条（节选）　旅行社与旅游车辆（船只）出租单位应当签订租车（船）合同，明确双方权利、义务和违约责任。
并列两项任务
-/
def check_7d91180beef9_42 : Rule := ⟨"旅行社与旅游车辆（船只）出租单位", "签订租车（船）合同", "明确双方权利、义务和违约责任", []⟩
theorem rule_7d91180beef9_42 (x : Record) :
    review check_7d91180beef9_42 x = .missing ↔ gap check_7d91180beef9_42 x :=
  missing_iff check_7d91180beef9_42 x
example : tests check_7d91180beef9_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第五条（节选）　市、县级人民政府应当加强农村公路工作的领导，制定扶持、促进农村公路发展的政策、措施。
并列两项任务
-/
def check_ac3e881e7463_5 : Rule := ⟨"市、县级人民政府", "加强农村公路工作的领导", "制定扶持、促进农村公路发展的政策、措施", []⟩
theorem rule_ac3e881e7463_5 (x : Record) :
    review check_ac3e881e7463_5 x = .missing ↔ gap check_ac3e881e7463_5 x :=
  missing_iff check_ac3e881e7463_5 x
example : tests check_ac3e881e7463_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四十一条（节选）　市、县级人民政府应当组织有关部门开展联合执法，建立日常巡查机制，加强对出租汽车营运秩序的监督检查，维护营运秩序和行业稳定。
并列四项任务
-/
def check_339beb2e424b_41 : Rule := ⟨"市、县级人民政府", "组织有关部门开展联合执法", "建立日常巡查机制", ["加强对出租汽车营运秩序的监督检查", "维护营运秩序和行业稳定"]⟩
theorem rule_339beb2e424b_41 (x : Record) :
    review check_339beb2e424b_41 x = .missing ↔ gap check_339beb2e424b_41 x :=
  missing_iff check_339beb2e424b_41 x
example : tests check_339beb2e424b_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第四条（节选）　市、县级人民政府应当加强对地名管理工作的组织领导，协调解决地名管理工作中的重大问题，指导、督促、监督地名管理工作。
并列三项任务
-/
def check_314aa3062457_4 : Rule := ⟨"市、县级人民政府", "加强对地名管理工作的组织领导", "协调解决地名管理工作中的重大问题", ["指导、督促、监督地名管理工作"]⟩
theorem rule_314aa3062457_4 (x : Record) :
    review check_314aa3062457_4 x = .missing ↔ gap check_314aa3062457_4 x :=
  missing_iff check_314aa3062457_4 x
example : tests check_314aa3062457_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第六条（节选）　市、县级人民政府应当编制城市供水突发事件应急预案，定期组织不同级别、类型的供水应急处置演练，提高供水应急保障能力。
并列三项任务
-/
def check_8f7c494d0a49_6 : Rule := ⟨"市、县级人民政府", "编制城市供水突发事件应急预案", "定期组织不同级别、类型的供水应急处置演练", ["提高供水应急保障能力"]⟩
theorem rule_8f7c494d0a49_6 (x : Record) :
    review check_8f7c494d0a49_6 x = .missing ↔ gap check_8f7c494d0a49_6 x :=
  missing_iff check_8f7c494d0a49_6 x
example : tests check_8f7c494d0a49_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第五条（节选）　城市绿化行政主管部门应当加强城市园林绿化科学研究和先进技术推广，维护城市生物多样性，推进生态文明建设。
并列三项任务
-/
def check_5a6112abb562_5 : Rule := ⟨"城市绿化行政主管部门", "加强城市园林绿化科学研究和先进技术推广", "维护城市生物多样性", ["推进生态文明建设"]⟩
theorem rule_5a6112abb562_5 (x : Record) :
    review check_5a6112abb562_5 x = .missing ↔ gap check_5a6112abb562_5 x :=
  missing_iff check_5a6112abb562_5 x
example : tests check_5a6112abb562_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第六条（节选）　市、县级人民政府应当加强绿化法律法规、科学知识的宣传，组织开展全民义务植树活动和群众性绿化工作。
并列两项任务
-/
def check_5a6112abb562_6 : Rule := ⟨"市、县级人民政府", "加强绿化法律法规、科学知识的宣传", "组织开展全民义务植树活动和群众性绿化工作", []⟩
theorem rule_5a6112abb562_6 (x : Record) :
    review check_5a6112abb562_6 x = .missing ↔ gap check_5a6112abb562_6 x :=
  missing_iff check_5a6112abb562_6 x
example : tests check_5a6112abb562_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第四条（节选）　市、县级精神文明建设委员会应当建立文明行为促进工作联席会议制度，明确联席会议成员单位职责分工，研究制定相关政策，协调解决有关重大问题。
并列四项任务
-/
def check_0630051f09c8_4 : Rule := ⟨"市、县级精神文明建设委员会", "建立文明行为促进工作联席会议制度", "明确联席会议成员单位职责分工", ["研究制定相关政策", "协调解决有关重大问题"]⟩
theorem rule_0630051f09c8_4 (x : Record) :
    review check_0630051f09c8_4 x = .missing ↔ gap check_0630051f09c8_4 x :=
  missing_iff check_0630051f09c8_4 x
example : tests check_0630051f09c8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十五条（节选）　新闻、宣传、文化、司法行政等部门应当组织报纸、广播、电视、网络等公共媒体积极宣传文明行为促进工作，开展文明行为促进普法宣传。
并列两项任务
-/
def check_0630051f09c8_25 : Rule := ⟨"新闻、宣传、文化、司法行政等部门", "组织报纸、广播、电视、网络等公共媒体积极宣传文明行为促进工作", "开展文明行为促进普法宣传", []⟩
theorem rule_0630051f09c8_25 (x : Record) :
    review check_0630051f09c8_25 x = .missing ↔ gap check_0630051f09c8_25 x :=
  missing_iff check_0630051f09c8_25 x
example : tests check_0630051f09c8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六条（节选）　市、县级人民政府应当加强各相关部门执法管理进住宅小区的监督检查，建立监督评价机制。
并列两项任务
-/
def check_25c00395baee_6 : Rule := ⟨"市、县级人民政府", "加强各相关部门执法管理进住宅小区的监督检查", "建立监督评价机制", []⟩
theorem rule_25c00395baee_6 (x : Record) :
    review check_25c00395baee_6 x = .missing ↔ gap check_25c00395baee_6 x :=
  missing_iff check_25c00395baee_6 x
example : tests check_25c00395baee_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第七条（节选）　市、县级人民政府应当建立健全职责明确、边界清晰、行为规范的生态环境综合执法监管体系，建立健全联防联控和信息共享等机制，加强执法队伍建设，提高执法公信力。
并列四项任务
-/
def check_f9474c35c808_7 : Rule := ⟨"市、县级人民政府", "建立健全职责明确、边界清晰、行为规范的生态环境综合执法监管体系", "建立健全联防联控和信息共享等机制", ["加强执法队伍建设", "提高执法公信力"]⟩
theorem rule_f9474c35c808_7 (x : Record) :
    review check_f9474c35c808_7 x = .missing ↔ gap check_f9474c35c808_7 x :=
  missing_iff check_f9474c35c808_7 x
example : tests check_f9474c35c808_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第八条（节选）　市、县级人民政府应当建立综合协调机制，统筹推进海绵城市建设工作。
并列两项任务
-/
def check_70c5c3eef338_8 : Rule := ⟨"市、县级人民政府", "建立综合协调机制", "统筹推进海绵城市建设工作", []⟩
theorem rule_70c5c3eef338_8 (x : Record) :
    review check_70c5c3eef338_8 x = .missing ↔ gap check_70c5c3eef338_8 x :=
  missing_iff check_70c5c3eef338_8 x
example : tests check_70c5c3eef338_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第五条（节选）　邮政企业、快递企业应当加强协同发展，整合共享资源，发展共同配送，创新末端服务方式，构建城乡一体化高效配送体系。
并列五项任务
-/
def check_6489091798a8_5 : Rule := ⟨"邮政企业、快递企业", "加强协同发展", "整合共享资源", ["发展共同配送", "创新末端服务方式", "构建城乡一体化高效配送体系"]⟩
theorem rule_6489091798a8_5 (x : Record) :
    review check_6489091798a8_5 x = .missing ↔ gap check_6489091798a8_5 x :=
  missing_iff check_6489091798a8_5 x
example : tests check_6489091798a8_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十一条（节选）　市、县级人民政府应当组织有关部门定期开展自然灾害风险普查工作，建立自然灾害数据库。
并列两项任务
-/
def check_bd806be771ec_11 : Rule := ⟨"市、县级人民政府", "组织有关部门定期开展自然灾害风险普查工作", "建立自然灾害数据库", []⟩
theorem rule_bd806be771ec_11 (x : Record) :
    review check_bd806be771ec_11 x = .missing ↔ gap check_bd806be771ec_11 x :=
  missing_iff check_bd806be771ec_11 x
example : tests check_bd806be771ec_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十五条（节选）　市、县级人民政府及其有关部门应当加强自然灾害防御工程建设，提高自然灾害防御能力。
并列两项任务
-/
def check_bd806be771ec_15 : Rule := ⟨"市、县级人民政府及其有关部门", "加强自然灾害防御工程建设", "提高自然灾害防御能力", []⟩
theorem rule_bd806be771ec_15 (x : Record) :
    review check_bd806be771ec_15 x = .missing ↔ gap check_bd806be771ec_15 x :=
  missing_iff check_bd806be771ec_15 x
example : tests check_bd806be771ec_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十七条（节选）　受风暴潮威胁的沿海地区县级人民政府应当加强海堤（海塘）、挡潮闸和沿海防护林等防御风暴潮工程体系建设，监督建筑物、构筑物的设计和施工符合防御风暴潮的需要。
并列两项任务
-/
def check_bd806be771ec_17 : Rule := ⟨"受风暴潮威胁的沿海地区县级人民政府", "加强海堤（海塘）、挡潮闸和沿海防护林等防御风暴潮工程体系建设", "监督建筑物、构筑物的设计和施工符合防御风暴潮的需要", []⟩
theorem rule_bd806be771ec_17 (x : Record) :
    review check_bd806be771ec_17 x = .missing ↔ gap check_bd806be771ec_17 x :=
  missing_iff check_bd806be771ec_17 x
example : tests check_bd806be771ec_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十二条（节选）　应急管理、商务、发展和改革、工业和信息化等有关部门应当建立健全全市统一的应急物资管理平台，明确重要应急物资储备目录和储备计划，落实重要应急物资的监管、生产、采购、储备、调拨、紧急配送。
并列三项任务
-/
def check_bd806be771ec_22 : Rule := ⟨"应急管理、商务、发展和改革、工业和信息化等有关部门", "建立健全全市统一的应急物资管理平台", "明确重要应急物资储备目录和储备计划", ["落实重要应急物资的监管、生产、采购、储备、调拨、紧急配送"]⟩
theorem rule_bd806be771ec_22 (x : Record) :
    review check_bd806be771ec_22 x = .missing ↔ gap check_bd806be771ec_22 x :=
  missing_iff check_bd806be771ec_22 x
example : tests check_bd806be771ec_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
