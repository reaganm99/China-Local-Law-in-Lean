import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十二条（节选）　村民委员会应当指导村民按照传统村落保护方案要求，开展相关建筑物、构筑物的新建、改建、扩建和外立面的装饰装修等活动。
并列两项任务
-/
def check_820066c043cf_22 : Rule := ⟨"村民委员会", "指导村民按照传统村落保护方案要求", "开展相关建筑物、构筑物的新建、改建、扩建和外立面的装饰装修等活动", []⟩
theorem rule_820066c043cf_22 (x : Record) :
    review check_820066c043cf_22 x = .missing ↔ gap check_820066c043cf_22 x :=
  missing_iff check_820066c043cf_22 x
example : tests check_820066c043cf_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第四条（节选）　市、区（县级市）人民政府应当建立停车管理和服务协调机制，完善管理和服务体制，制定政策措施，研究解决重大问题。
并列四项任务
-/
def check_b1f0c753829c_4 : Rule := ⟨"市、区（县级市）人民政府", "建立停车管理和服务协调机制", "完善管理和服务体制", ["制定政策措施", "研究解决重大问题"]⟩
theorem rule_b1f0c753829c_4 (x : Record) :
    review check_b1f0c753829c_4 x = .missing ↔ gap check_b1f0c753829c_4 x :=
  missing_iff check_b1f0c753829c_4 x
example : tests check_b1f0c753829c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第九条（节选）　市、区（县级市）人民政府应当加大危险废物利用和处置的科学研究投入，鼓励单位和个人在危险废物减量化、资源化、无害化等方面开展技术开发和推广应用。
并列两项任务
-/
def check_95c2a9fe0e96_9 : Rule := ⟨"市、区（县级市）人民政府", "加大危险废物利用和处置的科学研究投入", "鼓励单位和个人在危险废物减量化、资源化、无害化等方面开展技术开发和推广应用", []⟩
theorem rule_95c2a9fe0e96_9 (x : Record) :
    review check_95c2a9fe0e96_9 x = .missing ↔ gap check_95c2a9fe0e96_9 x :=
  missing_iff check_95c2a9fe0e96_9 x
example : tests check_95c2a9fe0e96_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第十一条（节选）　列入强制性清洁生产企业名单的企业应当实施强制性清洁生产审核，制定减少危险废物产生和资源化利用的方案并组织实施。
并列两项任务
-/
def check_95c2a9fe0e96_11 : Rule := ⟨"列入强制性清洁生产企业名单的企业", "实施强制性清洁生产审核", "制定减少危险废物产生和资源化利用的方案并组织实施", []⟩
theorem rule_95c2a9fe0e96_11 (x : Record) :
    review check_95c2a9fe0e96_11 x = .missing ↔ gap check_95c2a9fe0e96_11 x :=
  missing_iff check_95c2a9fe0e96_11 x
example : tests check_95c2a9fe0e96_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第六条（节选）　市、区（县级市）人民政府应当制定城乡供水安全突发事件应急预案，明确组织体系、响应等级、应对措施等内容。
并列两项任务
-/
def check_0aad0ee87cbc_6 : Rule := ⟨"市、区（县级市）人民政府", "制定城乡供水安全突发事件应急预案", "明确组织体系、响应等级、应对措施等内容", []⟩
theorem rule_0aad0ee87cbc_6 (x : Record) :
    review check_0aad0ee87cbc_6 x = .missing ↔ gap check_0aad0ee87cbc_6 x :=
  missing_iff check_0aad0ee87cbc_6 x
example : tests check_0aad0ee87cbc_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第九条（节选）　市、区（县级市）人民政府及其有关部门应当加强城乡供水安全宣传教育和科学知识普及工作，提高全社会安全用水、有偿用水和节约用水意识。
并列两项任务
-/
def check_0aad0ee87cbc_9 : Rule := ⟨"市、区（县级市）人民政府及其有关部门", "加强城乡供水安全宣传教育和科学知识普及工作", "提高全社会安全用水、有偿用水和节约用水意识", []⟩
theorem rule_0aad0ee87cbc_9 (x : Record) :
    review check_0aad0ee87cbc_9 x = .missing ↔ gap check_0aad0ee87cbc_9 x :=
  missing_iff check_0aad0ee87cbc_9 x
example : tests check_0aad0ee87cbc_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第七条（节选）　市、区（县级市）人民政府应当完善涉外公共服务工作机制，建立健全涉外公共服务平台，提供涉外信息咨询、政策引导、风险防范和外事礼仪等方面的指导和服务。
并列三项任务
-/
def check_7ab13944d29f_7 : Rule := ⟨"市、区（县级市）人民政府", "完善涉外公共服务工作机制", "建立健全涉外公共服务平台", ["提供涉外信息咨询、政策引导、风险防范和外事礼仪等方面的指导和服务"]⟩
theorem rule_7ab13944d29f_7 (x : Record) :
    review check_7ab13944d29f_7 x = .missing ↔ gap check_7ab13944d29f_7 x :=
  missing_iff check_7ab13944d29f_7 x
example : tests check_7ab13944d29f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十二条（节选）　市、区（县级市）教育主管部门应当组织规划建设具有招收和培养国际学生能力的中小学校，配备与之相适应的师资力量。
并列两项任务
-/
def check_7ab13944d29f_12 : Rule := ⟨"市、区（县级市）教育主管部门", "组织规划建设具有招收和培养国际学生能力的中小学校", "配备与之相适应的师资力量", []⟩
theorem rule_7ab13944d29f_12 (x : Record) :
    review check_7ab13944d29f_12 x = .missing ↔ gap check_7ab13944d29f_12 x :=
  missing_iff check_7ab13944d29f_12 x
example : tests check_7ab13944d29f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十五条（节选）　市、区（县级市）消费者权益保障部门应当探索与国外消费维权机构建立消费纠纷合作处理机制，健全涉外消费维权制度，及时处理涉外消费维权的投诉举报。
并列三项任务
-/
def check_7ab13944d29f_15 : Rule := ⟨"市、区（县级市）消费者权益保障部门", "探索与国外消费维权机构建立消费纠纷合作处理机制", "健全涉外消费维权制度", ["及时处理涉外消费维权的投诉举报"]⟩
theorem rule_7ab13944d29f_15 (x : Record) :
    review check_7ab13944d29f_15 x = .missing ↔ gap check_7ab13944d29f_15 x :=
  missing_iff check_7ab13944d29f_15 x
example : tests check_7ab13944d29f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十六条（节选）　市、区（县级市）人民政府应当培育特色海洋文化节庆活动，建设开放、共享的国际海上体育竞技、休闲娱乐环境。
并列两项任务
-/
def check_7ab13944d29f_26 : Rule := ⟨"市、区（县级市）人民政府", "培育特色海洋文化节庆活动", "建设开放、共享的国际海上体育竞技、休闲娱乐环境", []⟩
theorem rule_7ab13944d29f_26 (x : Record) :
    review check_7ab13944d29f_26 x = .missing ↔ gap check_7ab13944d29f_26 x :=
  missing_iff check_7ab13944d29f_26 x
example : tests check_7ab13944d29f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十七条（节选）　市、区（县级市）人民政府应当采取政策引导、优化环境、提供服务等措施，培育壮大本市国际精品体育赛事品牌，推动休闲体育运动发展，建设国际休闲运动城市。
并列四项任务
-/
def check_7ab13944d29f_27 : Rule := ⟨"市、区（县级市）人民政府", "采取政策引导、优化环境、提供服务等措施", "培育壮大本市国际精品体育赛事品牌", ["推动休闲体育运动发展", "建设国际休闲运动城市"]⟩
theorem rule_7ab13944d29f_27 (x : Record) :
    review check_7ab13944d29f_27 x = .missing ↔ gap check_7ab13944d29f_27 x :=
  missing_iff check_7ab13944d29f_27 x
example : tests check_7ab13944d29f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十六条（节选）　市、区（县级市）人民政府应当加强交通基础设施建设，构建满足国际交流需求的交通系统。
并列两项任务
-/
def check_7ab13944d29f_36 : Rule := ⟨"市、区（县级市）人民政府", "加强交通基础设施建设", "构建满足国际交流需求的交通系统", []⟩
theorem rule_7ab13944d29f_36 (x : Record) :
    review check_7ab13944d29f_36 x = .missing ↔ gap check_7ab13944d29f_36 x :=
  missing_iff check_7ab13944d29f_36 x
example : tests check_7ab13944d29f_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十条（节选）　有关部门应当制定政策措施，支持国际涉海保险业务的发展，推动本地保险经办机构与国际涉海保险机构的交流与合作。
并列三项任务
-/
def check_7ab13944d29f_40 : Rule := ⟨"有关部门", "制定政策措施", "支持国际涉海保险业务的发展", ["推动本地保险经办机构与国际涉海保险机构的交流与合作"]⟩
theorem rule_7ab13944d29f_40 (x : Record) :
    review check_7ab13944d29f_40 x = .missing ↔ gap check_7ab13944d29f_40 x :=
  missing_iff check_7ab13944d29f_40 x
example : tests check_7ab13944d29f_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十一条（节选）　市、区（县级市）人民政府应当完善国际化消费环境，建设特色街区和特色商品展销中心，推进国际化商圈和进口商品展示交易中心建设。
并列三项任务
-/
def check_7ab13944d29f_41 : Rule := ⟨"市、区（县级市）人民政府", "完善国际化消费环境", "建设特色街区和特色商品展销中心", ["推进国际化商圈和进口商品展示交易中心建设"]⟩
theorem rule_7ab13944d29f_41 (x : Record) :
    review check_7ab13944d29f_41 x = .missing ↔ gap check_7ab13944d29f_41 x :=
  missing_iff check_7ab13944d29f_41 x
example : tests check_7ab13944d29f_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第十条（节选）　市、区（县级市）人民政府及其有关部门应当开展城市风貌保护宣传和教育工作，提高公众的城市风貌保护意识。
并列两项任务
-/
def check_aa6d0d64f364_10 : Rule := ⟨"市、区（县级市）人民政府及其有关部门", "开展城市风貌保护宣传和教育工作", "提高公众的城市风貌保护意识", []⟩
theorem rule_aa6d0d64f364_10 (x : Record) :
    review check_aa6d0d64f364_10 x = .missing ↔ gap check_aa6d0d64f364_10 x :=
  missing_iff check_aa6d0d64f364_10 x
example : tests check_aa6d0d64f364_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四十七条（节选）　市、区（县级市）人民政府应当制定扶持政策，引导社会力量兴办医养结合机构。
并列两项任务
-/
def check_f9d788f9021c_47 : Rule := ⟨"市、区（县级市）人民政府", "制定扶持政策", "引导社会力量兴办医养结合机构", []⟩
theorem rule_f9d788f9021c_47 (x : Record) :
    review check_f9d788f9021c_47 x = .missing ↔ gap check_f9d788f9021c_47 x :=
  missing_iff check_f9d788f9021c_47 x
example : tests check_f9d788f9021c_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十六条（节选）　市、区（县级市）人民政府和有关部门应当建立健全文明行为表彰奖励制度，制定关爱道德模范、身边好人、文明市民等文明行为先进人物的政策，帮助其解决实际困难。
并列三项任务
-/
def check_7605d4e0e6dc_26 : Rule := ⟨"市、区（县级市）人民政府和有关部门", "建立健全文明行为表彰奖励制度", "制定关爱道德模范、身边好人、文明市民等文明行为先进人物的政策", ["帮助其解决实际困难"]⟩
theorem rule_7605d4e0e6dc_26 (x : Record) :
    review check_7605d4e0e6dc_26 x = .missing ↔ gap check_7605d4e0e6dc_26 x :=
  missing_iff check_7605d4e0e6dc_26 x
example : tests check_7605d4e0e6dc_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第四十一条（节选）　市、区（县级市）人民政府应当加强与文明行为促进工作有关的基础设施的规划、建设和管理，加大投入。
并列两项任务
-/
def check_7605d4e0e6dc_41 : Rule := ⟨"市、区（县级市）人民政府", "加强与文明行为促进工作有关的基础设施的规划、建设和管理", "加大投入", []⟩
theorem rule_7605d4e0e6dc_41 (x : Record) :
    review check_7605d4e0e6dc_41 x = .missing ↔ gap check_7605d4e0e6dc_41 x :=
  missing_iff check_7605d4e0e6dc_41 x
example : tests check_7605d4e0e6dc_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第四十七条（节选）　公安机关交通管理、交通运输等部门应当加强文明出行宣传教育，开展城市道路交通管理常态化执法，制止不文明交通行为，查处交通违法行为。
并列四项任务
-/
def check_7605d4e0e6dc_47 : Rule := ⟨"公安机关交通管理、交通运输等部门", "加强文明出行宣传教育", "开展城市道路交通管理常态化执法", ["制止不文明交通行为", "查处交通违法行为"]⟩
theorem rule_7605d4e0e6dc_47 (x : Record) :
    review check_7605d4e0e6dc_47 x = .missing ↔ gap check_7605d4e0e6dc_47 x :=
  missing_iff check_7605d4e0e6dc_47 x
example : tests check_7605d4e0e6dc_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十条（节选）　住房和城乡建设、规划、城市管理执法、环境保护、海洋渔业等部门应当制止城乡建设和管理中的不文明行为，依法查处破坏市容环境、违法建设、损毁公共设施、侵占绿地、污染生态环境等违法行为。
并列两项任务
-/
def check_7605d4e0e6dc_50 : Rule := ⟨"住房和城乡建设、规划、城市管理执法、环境保护、海洋渔业等部门", "制止城乡建设和管理中的不文明行为", "依法查处破坏市容环境、违法建设、损毁公共设施、侵占绿地、污染生态环境等违法行为", []⟩
theorem rule_7605d4e0e6dc_50 (x : Record) :
    review check_7605d4e0e6dc_50 x = .missing ↔ gap check_7605d4e0e6dc_50 x :=
  missing_iff check_7605d4e0e6dc_50 x
example : tests check_7605d4e0e6dc_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十一条（节选）　卫生行政部门、医疗卫生机构应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，提升服务质量，加强医患沟通，维护公平有序的就医环境。
并列五项任务
-/
def check_7605d4e0e6dc_51 : Rule := ⟨"卫生行政部门、医疗卫生机构", "加强文明行医、文明就医宣传", "加强医护人员职业道德建设", ["提升服务质量", "加强医患沟通", "维护公平有序的就医环境"]⟩
theorem rule_7605d4e0e6dc_51 (x : Record) :
    review check_7605d4e0e6dc_51 x = .missing ↔ gap check_7605d4e0e6dc_51 x :=
  missing_iff check_7605d4e0e6dc_51 x
example : tests check_7605d4e0e6dc_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第四条（节选）　市、文登区人民政府应当加强对文登西洋参保护和发展工作的领导，建立健全会商制度，协调文登西洋参保护和发展中的重大事项。
并列三项任务
-/
def check_f1b72052fde5_4 : Rule := ⟨"市、文登区人民政府", "加强对文登西洋参保护和发展工作的领导", "建立健全会商制度", ["协调文登西洋参保护和发展中的重大事项"]⟩
theorem rule_f1b72052fde5_4 (x : Record) :
    review check_f1b72052fde5_4 x = .missing ↔ gap check_f1b72052fde5_4 x :=
  missing_iff check_f1b72052fde5_4 x
example : tests check_f1b72052fde5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第七条（节选）　市、文登区人民政府及其有关部门应当加强文登西洋参保护和发展的宣传普及工作，扩大文登西洋参品牌影响力，培育传承文登西洋参文化。
并列三项任务
-/
def check_f1b72052fde5_7 : Rule := ⟨"市、文登区人民政府及其有关部门", "加强文登西洋参保护和发展的宣传普及工作", "扩大文登西洋参品牌影响力", ["培育传承文登西洋参文化"]⟩
theorem rule_f1b72052fde5_7 (x : Record) :
    review check_f1b72052fde5_7 x = .missing ↔ gap check_f1b72052fde5_7 x :=
  missing_iff check_f1b72052fde5_7 x
example : tests check_f1b72052fde5_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十一条（节选）　市、文登区人民政府农业农村主管部门应当建立良种质量保证制度，规范文登西洋参种子种苗的繁育、示范和推广，指导文登西洋参产地建设良种繁育基地。
并列三项任务
-/
def check_f1b72052fde5_11 : Rule := ⟨"市、文登区人民政府农业农村主管部门", "建立良种质量保证制度", "规范文登西洋参种子种苗的繁育、示范和推广", ["指导文登西洋参产地建设良种繁育基地"]⟩
theorem rule_f1b72052fde5_11 (x : Record) :
    review check_f1b72052fde5_11 x = .missing ↔ gap check_f1b72052fde5_11 x :=
  missing_iff check_f1b72052fde5_11 x
example : tests check_f1b72052fde5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第二十三条（节选）　市、文登区人民政府及其有关部门应当推动文登西洋参产业与食品餐饮、医疗保健、美容养生、文化旅游等产业深度融合，提升市场竞争力和品牌影响力。
并列两项任务
-/
def check_f1b72052fde5_23 : Rule := ⟨"市、文登区人民政府及其有关部门", "推动文登西洋参产业与食品餐饮、医疗保健、美容养生、文化旅游等产业深度融合", "提升市场竞争力和品牌影响力", []⟩
theorem rule_f1b72052fde5_23 (x : Record) :
    review check_f1b72052fde5_23 x = .missing ↔ gap check_f1b72052fde5_23 x :=
  missing_iff check_f1b72052fde5_23 x
example : tests check_f1b72052fde5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十条（节选）　市、文登区人民政府应当培育文登西洋参产品交易市场，规范市场秩序，促进产销对接。
并列三项任务
-/
def check_f1b72052fde5_30 : Rule := ⟨"市、文登区人民政府", "培育文登西洋参产品交易市场", "规范市场秩序", ["促进产销对接"]⟩
theorem rule_f1b72052fde5_30 (x : Record) :
    review check_f1b72052fde5_30 x = .missing ↔ gap check_f1b72052fde5_30 x :=
  missing_iff check_f1b72052fde5_30 x
example : tests check_f1b72052fde5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十四条（节选）　市、文登区人民政府市场监督管理部门应当加强对文登西洋参地理标志产品的产地范围、名称、质量特色、标准符合性、专用标志使用等的监督管理，保护生产经营者和消费者的合法权益。
并列两项任务
-/
def check_f1b72052fde5_34 : Rule := ⟨"市、文登区人民政府市场监督管理部门", "加强对文登西洋参地理标志产品的产地范围、名称、质量特色、标准符合性、专用标志使用等的监督管理", "保护生产经营者和消费者的合法权益", []⟩
theorem rule_f1b72052fde5_34 (x : Record) :
    review check_f1b72052fde5_34 x = .missing ↔ gap check_f1b72052fde5_34 x :=
  missing_iff check_f1b72052fde5_34 x
example : tests check_f1b72052fde5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十五条（节选）　文登西洋参地理标志证明商标的权利人应当规范和促进商标使用，提升商标价值，维护商标信誉。
并列三项任务
-/
def check_f1b72052fde5_35 : Rule := ⟨"文登西洋参地理标志证明商标的权利人", "规范和促进商标使用", "提升商标价值", ["维护商标信誉"]⟩
theorem rule_f1b72052fde5_35 (x : Record) :
    review check_f1b72052fde5_35 x = .missing ↔ gap check_f1b72052fde5_35 x :=
  missing_iff check_f1b72052fde5_35 x
example : tests check_f1b72052fde5_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第六条（节选）　市、区（县级市）人民政府应当加强森林防火先进技术的推广应用工作，鼓励使用防火新技术和设施设备，提高森林防火能力。
并列三项任务
-/
def check_58940e2b3e6b_6 : Rule := ⟨"市、区（县级市）人民政府", "加强森林防火先进技术的推广应用工作", "鼓励使用防火新技术和设施设备", ["提高森林防火能力"]⟩
theorem rule_58940e2b3e6b_6 (x : Record) :
    review check_58940e2b3e6b_6 x = .missing ↔ gap check_58940e2b3e6b_6 x :=
  missing_iff check_58940e2b3e6b_6 x
example : tests check_58940e2b3e6b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三十九条（节选）　市、区（县级市）人民政府应当制定海上搜救预案，定期组织开展海上搜救培训和应急演练。
并列两项任务
-/
def check_8fc48d1f0467_39 : Rule := ⟨"市、区（县级市）人民政府", "制定海上搜救预案", "定期组织开展海上搜救培训和应急演练", []⟩
theorem rule_8fc48d1f0467_39 (x : Record) :
    review check_8fc48d1f0467_39 x = .missing ↔ gap check_8fc48d1f0467_39 x :=
  missing_iff check_8fc48d1f0467_39 x
example : tests check_8fc48d1f0467_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二十三条（节选）　市、区（县级市）人民政府应当加强海洋垃圾污染防治工作，建立海洋垃圾监测、收集、运输及处置机制，落实属地管理责任。
并列三项任务
-/
def check_329ec2c4b1d8_23 : Rule := ⟨"市、区（县级市）人民政府", "加强海洋垃圾污染防治工作", "建立海洋垃圾监测、收集、运输及处置机制", ["落实属地管理责任"]⟩
theorem rule_329ec2c4b1d8_23 (x : Record) :
    review check_329ec2c4b1d8_23 x = .missing ↔ gap check_329ec2c4b1d8_23 x :=
  missing_iff check_329ec2c4b1d8_23 x
example : tests check_329ec2c4b1d8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十二条（节选）　市、区（县级市）人民政府应当加强对温泉自然遗迹和历史文化遗产的保护，加强温泉品牌推广建设。
并列两项任务
-/
def check_5aebaae81f5b_22 : Rule := ⟨"市、区（县级市）人民政府", "加强对温泉自然遗迹和历史文化遗产的保护", "加强温泉品牌推广建设", []⟩
theorem rule_5aebaae81f5b_22 (x : Record) :
    review check_5aebaae81f5b_22 x = .missing ↔ gap check_5aebaae81f5b_22 x :=
  missing_iff check_5aebaae81f5b_22 x
example : tests check_5aebaae81f5b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第三条（节选）　市、区（县级市）人民政府应当统筹建设和利用生活垃圾资源化利用设施，协调解决生活垃圾资源化利用用地、设施共建共享等重大问题。
并列两项任务
-/
def check_4bcd00716b3e_3 : Rule := ⟨"市、区（县级市）人民政府", "统筹建设和利用生活垃圾资源化利用设施", "协调解决生活垃圾资源化利用用地、设施共建共享等重大问题", []⟩
theorem rule_4bcd00716b3e_3 (x : Record) :
    review check_4bcd00716b3e_3 x = .missing ↔ gap check_4bcd00716b3e_3 x :=
  missing_iff check_4bcd00716b3e_3 x
example : tests check_4bcd00716b3e_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十条（节选）　市、区（县级市）人民政府应当制定低附加值可回收物的财政扶持政策，引导、支持企业充分利用低附加值可回收物。
并列两项任务
-/
def check_4bcd00716b3e_10 : Rule := ⟨"市、区（县级市）人民政府", "制定低附加值可回收物的财政扶持政策", "引导、支持企业充分利用低附加值可回收物", []⟩
theorem rule_4bcd00716b3e_10 (x : Record) :
    review check_4bcd00716b3e_10 x = .missing ↔ gap check_4bcd00716b3e_10 x :=
  missing_iff check_4bcd00716b3e_10 x
example : tests check_4bcd00716b3e_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十八条（节选）　市、区（县级市）人民政府应当引导企业探索贝壳类垃圾的资源化利用途径，支持企业和科研机构加强贝壳用于饲料添加剂、肥料等方面的研发与应用。
并列两项任务
-/
def check_4bcd00716b3e_18 : Rule := ⟨"市、区（县级市）人民政府", "引导企业探索贝壳类垃圾的资源化利用途径", "支持企业和科研机构加强贝壳用于饲料添加剂、肥料等方面的研发与应用", []⟩
theorem rule_4bcd00716b3e_18 (x : Record) :
    review check_4bcd00716b3e_18 x = .missing ↔ gap check_4bcd00716b3e_18 x :=
  missing_iff check_4bcd00716b3e_18 x
example : tests check_4bcd00716b3e_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十七条（节选）　市、区（县级市）人民政府应当采取政策鼓励、服务吸引等措施，引导城市建成区内的各类专业市场和集贸市场进入室内经营。
并列两项任务
-/
def check_a351da003a05_47 : Rule := ⟨"市、区（县级市）人民政府", "采取政策鼓励、服务吸引等措施", "引导城市建成区内的各类专业市场和集贸市场进入室内经营", []⟩
theorem rule_a351da003a05_47 (x : Record) :
    review check_a351da003a05_47 x = .missing ↔ gap check_a351da003a05_47 x :=
  missing_iff check_a351da003a05_47 x
example : tests check_a351da003a05_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十九条（节选）　市、区（县级市）人民政府应当建立违法建筑处置机制，明确责任分工，做好违法建筑的防控和治理工作。
并列三项任务
-/
def check_a351da003a05_59 : Rule := ⟨"市、区（县级市）人民政府", "建立违法建筑处置机制", "明确责任分工", ["做好违法建筑的防控和治理工作"]⟩
theorem rule_a351da003a05_59 (x : Record) :
    review check_a351da003a05_59 x = .missing ↔ gap check_a351da003a05_59 x :=
  missing_iff check_a351da003a05_59 x
example : tests check_a351da003a05_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十一条（节选）　市、区（县级市）人民政府应当发挥精致城市建设的主导作用，协调社会各界力量共同推进精致城市建设目标任务的落实。
并列两项任务
-/
def check_a351da003a05_71 : Rule := ⟨"市、区（县级市）人民政府", "发挥精致城市建设的主导作用", "协调社会各界力量共同推进精致城市建设目标任务的落实", []⟩
theorem rule_a351da003a05_71 (x : Record) :
    review check_a351da003a05_71 x = .missing ↔ gap check_a351da003a05_71 x :=
  missing_iff check_a351da003a05_71 x
example : tests check_a351da003a05_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十七条（节选）　市、区（县级市）供水主管部门应当加强对城市公共供水管网设施运行的监督管理，支持和推动老旧供水管网设施改造。
并列两项任务
-/
def check_96c2df1d4fe3_27 : Rule := ⟨"市、区（县级市）供水主管部门", "加强对城市公共供水管网设施运行的监督管理", "支持和推动老旧供水管网设施改造", []⟩
theorem rule_96c2df1d4fe3_27 (x : Record) :
    review check_96c2df1d4fe3_27 x = .missing ↔ gap check_96c2df1d4fe3_27 x :=
  missing_iff check_96c2df1d4fe3_27 x
example : tests check_96c2df1d4fe3_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十六条（节选）　市、区（县级市）人民政府应当推进海绵城市建设，提高雨水资源化利用水平。
并列两项任务
-/
def check_96c2df1d4fe3_36 : Rule := ⟨"市、区（县级市）人民政府", "推进海绵城市建设", "提高雨水资源化利用水平", []⟩
theorem rule_96c2df1d4fe3_36 (x : Record) :
    review check_96c2df1d4fe3_36 x = .missing ↔ gap check_96c2df1d4fe3_36 x :=
  missing_iff check_96c2df1d4fe3_36 x
example : tests check_96c2df1d4fe3_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十一条（节选）　市、区（县级市）农业农村、水行政等主管部门应当推进农业节水社会化服务体系建设，提高农业用水效率。
并列两项任务
-/
def check_96c2df1d4fe3_41 : Rule := ⟨"市、区（县级市）农业农村、水行政等主管部门", "推进农业节水社会化服务体系建设", "提高农业用水效率", []⟩
theorem rule_96c2df1d4fe3_41 (x : Record) :
    review check_96c2df1d4fe3_41 x = .missing ↔ gap check_96c2df1d4fe3_41 x :=
  missing_iff check_96c2df1d4fe3_41 x
example : tests check_96c2df1d4fe3_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十三条（节选）　市、区（县级市）人民政府应当制定扶持政策，鼓励海水淡化和综合利用。
并列两项任务
-/
def check_96c2df1d4fe3_43 : Rule := ⟨"市、区（县级市）人民政府", "制定扶持政策", "鼓励海水淡化和综合利用", []⟩
theorem rule_96c2df1d4fe3_43 (x : Record) :
    review check_96c2df1d4fe3_43 x = .missing ↔ gap check_96c2df1d4fe3_43 x :=
  missing_iff check_96c2df1d4fe3_43 x
example : tests check_96c2df1d4fe3_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第八条（节选）　市、区（县级市）人民政府和有关部门应当组织开展饮用水水源地保护的宣传教育，普及饮用水水源地保护的法律法规和科学知识，提高公众保护饮用水水源地的意识。
并列三项任务
-/
def check_ccbaa8488601_8 : Rule := ⟨"市、区（县级市）人民政府和有关部门", "组织开展饮用水水源地保护的宣传教育", "普及饮用水水源地保护的法律法规和科学知识", ["提高公众保护饮用水水源地的意识"]⟩
theorem rule_ccbaa8488601_8 (x : Record) :
    review check_ccbaa8488601_8 x = .missing ↔ gap check_ccbaa8488601_8 x :=
  missing_iff check_ccbaa8488601_8 x
example : tests check_ccbaa8488601_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十条（节选）　市、区（县级市）人民政府应当组织制定饮用水安全突发事件应急预案，建设应急物资储备库，完善预警机制和保障措施。
并列三项任务
-/
def check_ccbaa8488601_30 : Rule := ⟨"市、区（县级市）人民政府", "组织制定饮用水安全突发事件应急预案", "建设应急物资储备库", ["完善预警机制和保障措施"]⟩
theorem rule_ccbaa8488601_30 (x : Record) :
    review check_ccbaa8488601_30 x = .missing ↔ gap check_ccbaa8488601_30 x :=
  missing_iff check_ccbaa8488601_30 x
example : tests check_ccbaa8488601_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
