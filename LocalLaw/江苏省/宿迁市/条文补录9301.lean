import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会规定的事项；（二）市人民代表大会及其常务委员会的立法制度；（三）本市特别重大事项；（四）市人民代表大会认为应当由其规定的事项。
按项核对地方立法事项
-/
def check_293e5007a7be_10 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会规定的事项", "市人民代表大会及其常务委员会的立法制度", "本市特别重大事项", "市人民代表大会认为应当由其规定的事项"]⟩
theorem rule_293e5007a7be_10 (i : Nat) (e : Evidence) :
    review check_293e5007a7be_10 i e = positive check_293e5007a7be_10.mode ↔
    e.scope check_293e5007a7be_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_293e5007a7be_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_293e5007a7be_10 i e
example : tests check_293e5007a7be_10 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十七条（节选）　文化广电和旅游（文物）部门应当加强对下列大运河沿线非物质文化遗产的发掘、整理、研究和保护：（一）柳琴戏、淮海戏、苏北大鼓、苏北琴书等传统戏剧曲艺；（二）天岗锣鼓、霸王锣鼓、顺河舞龙、丁嘴跑驴等传统音乐舞蹈；（三）白酒酿造技艺、云渡桃雕技艺、乾隆贡酥制作技艺、黄狗猪头肉烹饪技艺等传统技艺；（四）皂河龙王庙会、来龙庵庙会等民俗；（五）项羽传说、来龙庵燃灯大师传奇故事等民间文学；（六）其他应当加强发掘、整理、研究和保护的非物质文化遗产代表性项目。
按项核对办理要求
-/
def check_d5a0f0e57234_17 : Rule :=
  ⟨"文化广电和旅游（文物）部门应当加强对下列大运河沿线非物质文化遗产的发掘、整理、研究和保护：", .duty, ["柳琴戏、淮海戏、苏北大鼓、苏北琴书等传统戏剧曲艺", "天岗锣鼓、霸王锣鼓、顺河舞龙、丁嘴跑驴等传统音乐舞蹈", "白酒酿造技艺、云渡桃雕技艺、乾隆贡酥制作技艺、黄狗猪头肉烹饪技艺等传统技艺", "皂河龙王庙会、来龙庵庙会等民俗", "项羽传说、来龙庵燃灯大师传奇故事等民间文学", "其他应当加强发掘、整理、研究和保护的非物质文化遗产代表性项目"]⟩
theorem rule_d5a0f0e57234_17 (i : Nat) (e : Evidence) :
    review check_d5a0f0e57234_17 i e = positive check_d5a0f0e57234_17.mode ↔
    e.scope check_d5a0f0e57234_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5a0f0e57234_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5a0f0e57234_17 i e
example : tests check_d5a0f0e57234_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第二十一条（节选）　市、县（区）人民政府应当在符合大运河文化遗产保护规划和其他保护性要求的前提下，按照适度、合理、可持续的要求，开展下列大运河文化遗产传承和利用活动：（一）科学规划和建设展示中心、纪念馆、主题公园、传承基地等各类大运河文化遗产展陈传承设施；（二）开发、推广大运河特色旅游产品和旅游线路，发展休闲产业、康养产业、特色旅游、生态观光等；（三）推动工业、文化遗存活化利用，依托工业遗址、河道设施、故居商号等，创新功能运用，促进历史遗存与现代服务有机融合；（四）开展大运河沿线历史文化名城、名镇、名村、街区整体保护利用；（五）开展非物质文化遗产发掘、整理和研究，为代表性项目的保存、研究、宣传、展示、交流提供资金、场所等支持；（六）其他有利于大运河文化遗产传承和利用的活动。
按项核对办理要求
-/
def check_d5a0f0e57234_21 : Rule :=
  ⟨"市、县（区）人民政府应当在符合大运河文化遗产保护规划和其他保护性要求的前提下，按照适度、合理、可持续的要求，开展下列大运河文化遗产传承和利用活动：", .duty, ["科学规划和建设展示中心、纪念馆、主题公园、传承基地等各类大运河文化遗产展陈传承设施", "开发、推广大运河特色旅游产品和旅游线路，发展休闲产业、康养产业、特色旅游、生态观光等", "推动工业、文化遗存活化利用，依托工业遗址、河道设施、故居商号等，创新功能运用，促进历史遗存与现代服务有机融合", "开展大运河沿线历史文化名城、名镇、名村、街区整体保护利用", "开展非物质文化遗产发掘、整理和研究，为代表性项目的保存、研究、宣传、展示、交流提供资金、场所等支持", "其他有利于大运河文化遗产传承和利用的活动"]⟩
theorem rule_d5a0f0e57234_21 (i : Nat) (e : Evidence) :
    review check_d5a0f0e57234_21 i e = positive check_d5a0f0e57234_21.mode ↔
    e.scope check_d5a0f0e57234_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5a0f0e57234_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5a0f0e57234_21 i e
example : tests check_d5a0f0e57234_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第二十二条（节选）　文化广电和旅游（文物）部门应当会同有关部门，采取下列措施，促进大运河文化遗产传承和利用：（一）加强对大运河非物质文化遗产代表性项目的传承人和后继人才的培养，提供必要的传承、展示平台，支持相关产品宣传和销售；（二）培育和发展大运河文化创意设计服务、文化投资运营、文化娱乐休闲服务等文化产业；（三）组织开展以弘扬大运河文化为主题的戏曲、文学、影视、书法、美术等文艺作品创作和展演展播活动，弘扬传播大运河文化；（四）推动将大运河文化遗产特有元素和符号应用于建筑、场所、交通设施以及其他空间进行展示；（五）结合传统节庆以及传统民俗活动，系统性组织开展宣传、展示活动，促进大运河文化遗产与日常生活的有机融合；（六）其他有利于大运河文化遗产传承和利用的措施。
按项核对办理要求
-/
def check_d5a0f0e57234_22 : Rule :=
  ⟨"文化广电和旅游（文物）部门应当会同有关部门，采取下列措施，促进大运河文化遗产传承和利用：", .duty, ["加强对大运河非物质文化遗产代表性项目的传承人和后继人才的培养，提供必要的传承、展示平台，支持相关产品宣传和销售", "培育和发展大运河文化创意设计服务、文化投资运营、文化娱乐休闲服务等文化产业", "组织开展以弘扬大运河文化为主题的戏曲、文学、影视、书法、美术等文艺作品创作和展演展播活动，弘扬传播大运河文化", "推动将大运河文化遗产特有元素和符号应用于建筑、场所、交通设施以及其他空间进行展示", "结合传统节庆以及传统民俗活动，系统性组织开展宣传、展示活动，促进大运河文化遗产与日常生活的有机融合", "其他有利于大运河文化遗产传承和利用的措施"]⟩
theorem rule_d5a0f0e57234_22 (i : Nat) (e : Evidence) :
    review check_d5a0f0e57234_22 i e = positive check_d5a0f0e57234_22.mode ↔
    e.scope check_d5a0f0e57234_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5a0f0e57234_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5a0f0e57234_22 i e
example : tests check_d5a0f0e57234_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第九条（节选）　鼓励企业实施下列行为：（一）开展工业固体废物资源综合利用评价；（二）非强制性清洁生产企业自愿实施清洁生产审核；（三）综合利用工业固体废物进行生产。
按项核对政策支持
-/
def check_ba91a7143633_9 : Rule :=
  ⟨"鼓励企业实施下列行为：", .support, ["开展工业固体废物资源综合利用评价", "非强制性清洁生产企业自愿实施清洁生产审核", "综合利用工业固体废物进行生产"]⟩
theorem rule_ba91a7143633_9 (i : Nat) (e : Evidence) :
    review check_ba91a7143633_9 i e = positive check_ba91a7143633_9.mode ↔
    e.scope check_ba91a7143633_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba91a7143633_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba91a7143633_9 i e
example : tests check_ba91a7143633_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二十七条（节选）　酒产区地下水保护区内相关单位，应当采取下列措施，防止地下水污染：（一）对植被破坏后裸露的山体、砂坑等进行生态修复；（二）对遗留的矿坑、钻孔、探槽等进行封闭、回填；（三）对储灰场采取防渗漏、防扬散、防雨淋等措施；（四）其他防止地下水污染的措施。
按项核对办理要求
-/
def check_ec398fad8ef5_27 : Rule :=
  ⟨"酒产区地下水保护区内相关单位，应当采取下列措施，防止地下水污染：", .duty, ["对植被破坏后裸露的山体、砂坑等进行生态修复", "对遗留的矿坑、钻孔、探槽等进行封闭、回填", "对储灰场采取防渗漏、防扬散、防雨淋等措施", "其他防止地下水污染的措施"]⟩
theorem rule_ec398fad8ef5_27 (i : Nat) (e : Evidence) :
    review check_ec398fad8ef5_27 i e = positive check_ec398fad8ef5_27.mode ↔
    e.scope check_ec398fad8ef5_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec398fad8ef5_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec398fad8ef5_27 i e
example : tests check_ec398fad8ef5_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十二条（节选）　下列反映社会信用主体守法诚信状态的信息，应当按照国家和省有关规定记入其信用档案：（一）党政机关、群团组织、社会组织在履行职责过程中产生或者掌握的相关主体受表彰奖励等信息；（二）参与志愿服务、无偿献血、慈善捐赠活动等信息；（三）反映其守法诚信状态的其他信息。
按项核对办理要求
-/
def check_5079ded6f420_12 : Rule :=
  ⟨"下列反映社会信用主体守法诚信状态的信息，应当按照国家和省有关规定记入其信用档案：", .duty, ["党政机关、群团组织、社会组织在履行职责过程中产生或者掌握的相关主体受表彰奖励等信息", "参与志愿服务、无偿献血、慈善捐赠活动等信息", "反映其守法诚信状态的其他信息"]⟩
theorem rule_5079ded6f420_12 (i : Nat) (e : Evidence) :
    review check_5079ded6f420_12 i e = positive check_5079ded6f420_12.mode ↔
    e.scope check_5079ded6f420_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5079ded6f420_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5079ded6f420_12 i e
example : tests check_5079ded6f420_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十九条（节选）　本市地方性法规规定的严重失信主体名单制度，应当限定在国家有关文件规定的领域内，并限制在下列范围：（一）严重危害人民群众身体健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会秩序的；（三）有履行能力但是拒不履行、逃避执行法定义务，严重影响行政机关公信的。
按项核对办理要求
-/
def check_5079ded6f420_29 : Rule :=
  ⟨"本市地方性法规规定的严重失信主体名单制度，应当限定在国家有关文件规定的领域内，并限制在下列范围：", .duty, ["严重危害人民群众身体健康和生命安全的", "严重破坏市场公平竞争秩序和社会秩序的", "有履行能力但是拒不履行、逃避执行法定义务，严重影响行政机关公信的"]⟩
theorem rule_5079ded6f420_29 (i : Nat) (e : Evidence) :
    review check_5079ded6f420_29 i e = positive check_5079ded6f420_29.mode ↔
    e.scope check_5079ded6f420_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5079ded6f420_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5079ded6f420_29 i e
example : tests check_5079ded6f420_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十五条（节选）　本市地方失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：（一）在行政管理和公共服务中，限制享受相关便利；（二）在日常监督管理和专项检查中，列为重点监督管理对象，提高抽查比例、增加检查频次，加强现场检查；（三）在财政性资金补助、创业扶持等政府优惠政策实施中，作出相应限制；（四）在公共资源交易中，予以相应减分、降低信用等次；（五）限制参与政府投资或者政府与社会资本合作的建设项目，或者予以提高保证金比例；（六）在评比表彰中，作出相应限制；（七）取消财政性资金补助、项目支持；（八）撤销相关荣誉；（九）本市地方性法规规定的其他失信惩戒措施。
按项核对办理要求
-/
def check_5079ded6f420_35 : Rule :=
  ⟨"本市地方失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：", .duty, ["在行政管理和公共服务中，限制享受相关便利", "在日常监督管理和专项检查中，列为重点监督管理对象，提高抽查比例、增加检查频次，加强现场检查", "在财政性资金补助、创业扶持等政府优惠政策实施中，作出相应限制", "在公共资源交易中，予以相应减分、降低信用等次", "限制参与政府投资或者政府与社会资本合作的建设项目，或者予以提高保证金比例", "在评比表彰中，作出相应限制", "取消财政性资金补助、项目支持", "撤销相关荣誉", "本市地方性法规规定的其他失信惩戒措施"]⟩
theorem rule_5079ded6f420_35 (i : Nat) (e : Evidence) :
    review check_5079ded6f420_35 i e = positive check_5079ded6f420_35.mode ↔
    e.scope check_5079ded6f420_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5079ded6f420_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5079ded6f420_35 i e
example : tests check_5079ded6f420_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第九条（节选）　窨井盖维护管理责任主体按照下列规定确定：（一）窨井盖所有权人或者管理人是维护管理责任主体；（二）存在多个所有权人或者管理人的，应当协商约定一个所有权人或者管理人为维护管理责任主体，其他所有权人或者管理人共同承担维护管理责任；（三）无法确定窨井盖所有权人或者管理人的，由窨井盖所在地镇人民政府、街道办事处履行维护管理职责。
按项核对办理规定
-/
def check_80136d626bf8_9 : Rule :=
  ⟨"窨井盖维护管理责任主体按照下列规定确定：", .standard, ["窨井盖所有权人或者管理人是维护管理责任主体", "存在多个所有权人或者管理人的，应当协商约定一个所有权人或者管理人为维护管理责任主体，其他所有权人或者管理人共同承担维护管理责任", "无法确定窨井盖所有权人或者管理人的，由窨井盖所在地镇人民政府、街道办事处履行维护管理职责"]⟩
theorem rule_80136d626bf8_9 (i : Nat) (e : Evidence) :
    review check_80136d626bf8_9 i e = positive check_80136d626bf8_9.mode ↔
    e.scope check_80136d626bf8_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80136d626bf8_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_80136d626bf8_9 i e
example : tests check_80136d626bf8_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
