import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十三条（节选）　对来电人提出的热线事项，热线受理人员应当按照下列规定进行处理：（一）对于能当场答复或者处理的，应当直接答复或者处理；（二）对于不能当场答复或者处理的，应当按照职责、属地或者行业管理要求，及时将工作流转单转至承办单位办理；（三）对于进入复议、仲裁、诉讼等程序的，应当告知来电人按原途径解决。
按项核对办理要求
-/
def check_55188a4fd589_23 : Rule :=
  ⟨"对来电人提出的热线事项，热线受理人员应当按照下列规定进行处理：", .duty, ["对于能当场答复或者处理的，应当直接答复或者处理", "对于不能当场答复或者处理的，应当按照职责、属地或者行业管理要求，及时将工作流转单转至承办单位办理", "对于进入复议、仲裁、诉讼等程序的，应当告知来电人按原途径解决"]⟩
theorem rule_55188a4fd589_23 (i : Nat) (e : Evidence) :
    review check_55188a4fd589_23 i e = positive check_55188a4fd589_23.mode ↔
    e.scope check_55188a4fd589_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55188a4fd589_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_55188a4fd589_23 i e
example : tests check_55188a4fd589_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第三十三条（节选）　市热线工作机构应当通过新闻媒介、网络等渠道，依法公开热线事项受理与办理的下列信息：（一）受理渠道、办理标准及流程；（二）每月受理数据；（三）承办单位办理热线事项办结情况、典型案例；（四）其他应当公开的事项。
按项核对办理要求
-/
def check_55188a4fd589_33 : Rule :=
  ⟨"市热线工作机构应当通过新闻媒介、网络等渠道，依法公开热线事项受理与办理的下列信息：", .duty, ["受理渠道、办理标准及流程", "每月受理数据", "承办单位办理热线事项办结情况、典型案例", "其他应当公开的事项"]⟩
theorem rule_55188a4fd589_33 (i : Nat) (e : Evidence) :
    review check_55188a4fd589_33 i e = positive check_55188a4fd589_33.mode ↔
    e.scope check_55188a4fd589_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55188a4fd589_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_55188a4fd589_33 i e
example : tests check_55188a4fd589_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十条（节选）　提请的议案或者报告一般应当包括下列主要内容：(一)基本情况;(二)有关法律、法规和政策依据;(三)需要解决的主要问题和解决方案;(四)必要性、可行性说明，统计数据等其他有关资料;(五)在实施与办理过程中遇到的问题以及采取的相应措施。
按项核对办理要求
-/
def check_a7862a613140_10 : Rule :=
  ⟨"提请的议案或者报告一般应当包括下列主要内容：", .duty, ["基本情况", "有关法律、法规和政策依据", "需要解决的主要问题和解决方案", "必要性、可行性说明，统计数据等其他有关资料", "在实施与办理过程中遇到的问题以及采取的相应措施"]⟩
theorem rule_a7862a613140_10 (i : Nat) (e : Evidence) :
    review check_a7862a613140_10 i e = positive check_a7862a613140_10.mode ↔
    e.scope check_a7862a613140_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7862a613140_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7862a613140_10 i e
example : tests check_a7862a613140_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十一条（节选）　企业可以通过下列形式实行厂务公开：（一）召开职工代表大会；（二）向职工董事、职工监事报告或者通报；（三）召开厂情发布会通报；（四）一般性事项可以采取设立厂务公开栏，或者通过企业内部信息网络、广播、电视、报刊、板报等形式公开通报；（五）便于职工知晓的其他形式。
按项核对可选方式
-/
def check_441b8cf717e2_41 : Rule :=
  ⟨"企业可以通过下列形式实行厂务公开：", .option, ["召开职工代表大会", "向职工董事、职工监事报告或者通报", "召开厂情发布会通报", "一般性事项可以采取设立厂务公开栏，或者通过企业内部信息网络、广播、电视、报刊、板报等形式公开通报", "便于职工知晓的其他形式"]⟩
theorem rule_441b8cf717e2_41 (i : Nat) (e : Evidence) :
    review check_441b8cf717e2_41 i e = positive check_441b8cf717e2_41.mode ↔
    e.scope check_441b8cf717e2_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_441b8cf717e2_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_441b8cf717e2_41 i e
example : tests check_441b8cf717e2_41 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十六条（节选）　公共停车场的建设用地使用权按照下列方式供应：（一）政府全额投资的公共停车场是城市基础设施，可以通过划拨方式供应，鼓励采取长期租赁、租赁出让相结合、弹性出让等方式供应；（二）在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当通过招标、拍卖或者挂牌方式供应；（三）对新建独立占地、营利性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供应；（四）法律、法规规定的其他方式。
按项核对办理规定
-/
def check_097c51d32d21_16 : Rule :=
  ⟨"公共停车场的建设用地使用权按照下列方式供应：", .standard, ["政府全额投资的公共停车场是城市基础设施，可以通过划拨方式供应，鼓励采取长期租赁、租赁出让相结合、弹性出让等方式供应", "在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当通过招标、拍卖或者挂牌方式供应", "对新建独立占地、营利性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供应", "法律、法规规定的其他方式"]⟩
theorem rule_097c51d32d21_16 (i : Nat) (e : Evidence) :
    review check_097c51d32d21_16 i e = positive check_097c51d32d21_16.mode ↔
    e.scope check_097c51d32d21_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_097c51d32d21_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_097c51d32d21_16 i e
example : tests check_097c51d32d21_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十条（节选）　名泉泉池、泉渠及其人文景观的日常维护管理按照下列规定分工负责：（一）位于风景名胜区、公园内的，由风景名胜区或者公园的管理机构负责；（二）位于单位用地范围内的，由用地单位负责；（三）位于居（村）民用地范围内的，由居（村）民委员会负责；（四）上述范围之外，由其所在的区县名泉保护主管部门确定的单位或者个人负责。
按项核对办理规定
-/
def check_c423a8a4710f_20 : Rule :=
  ⟨"名泉泉池、泉渠及其人文景观的日常维护管理按照下列规定分工负责：", .standard, ["位于风景名胜区、公园内的，由风景名胜区或者公园的管理机构负责", "位于单位用地范围内的，由用地单位负责", "位于居（村）民用地范围内的，由居（村）民委员会负责", "上述范围之外，由其所在的区县名泉保护主管部门确定的单位或者个人负责"]⟩
theorem rule_c423a8a4710f_20 (i : Nat) (e : Evidence) :
    review check_c423a8a4710f_20 i e = positive check_c423a8a4710f_20.mode ↔
    e.scope check_c423a8a4710f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c423a8a4710f_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c423a8a4710f_20 i e
example : tests check_c423a8a4710f_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第十一条（节选）　本市按照下列规定构建城乡规划体系：（一）以城乡发展战略为指导，编制城市、县城、镇的总体规划；（二）依据总体规划，编制控制性详细规划，根据需要编制重要地块和建设项目的修建性详细规划；（三）根据农村经济社会发展水平和需要，编制村庄规划；（四）按照总体规划要求和行业发展需要，编制各类专项规划；（五）对产业发展、生态保护等有特殊要求的区域，编制特定区域规划；（六）根据城市规划编制不同阶段、不同区域的特点和管理需求，编制相应类型的城市设计。
按项核对办理规定
-/
def check_e171b07aa5df_11 : Rule :=
  ⟨"本市按照下列规定构建城乡规划体系：", .standard, ["以城乡发展战略为指导，编制城市、县城、镇的总体规划", "依据总体规划，编制控制性详细规划，根据需要编制重要地块和建设项目的修建性详细规划", "根据农村经济社会发展水平和需要，编制村庄规划", "按照总体规划要求和行业发展需要，编制各类专项规划", "对产业发展、生态保护等有特殊要求的区域，编制特定区域规划", "根据城市规划编制不同阶段、不同区域的特点和管理需求，编制相应类型的城市设计"]⟩
theorem rule_e171b07aa5df_11 (i : Nat) (e : Evidence) :
    review check_e171b07aa5df_11 i e = positive check_e171b07aa5df_11.mode ↔
    e.scope check_e171b07aa5df_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e171b07aa5df_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e171b07aa5df_11 i e
example : tests check_e171b07aa5df_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二十九条（节选）　临时占用城市道路的，应当持下列资料办理许可手续：（一）临时占用道路申请书；（二）占用位置示意图、平面图现场照片和其它相关材料；（三）道路施工作业及交通组织方案；（四）对原有设施的保护方案。
按项核对办理要求
-/
def check_1d68ba7b3e30_29 : Rule :=
  ⟨"临时占用城市道路的，应当持下列资料办理许可手续：", .duty, ["临时占用道路申请书", "占用位置示意图、平面图现场照片和其它相关材料", "道路施工作业及交通组织方案", "对原有设施的保护方案"]⟩
theorem rule_1d68ba7b3e30_29 (i : Nat) (e : Evidence) :
    review check_1d68ba7b3e30_29 i e = positive check_1d68ba7b3e30_29.mode ↔
    e.scope check_1d68ba7b3e30_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d68ba7b3e30_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d68ba7b3e30_29 i e
example : tests check_1d68ba7b3e30_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十条（节选）　需要挖掘城市道路的，应当持下列资料办理许可手续：（一）挖掘道路申请书；（二）规划部门的批准文件和有关设计文件；（三）道路施工作业及交通组织方案；（四）对原有设施的保护方案。
按项核对办理要求
-/
def check_1d68ba7b3e30_30 : Rule :=
  ⟨"需要挖掘城市道路的，应当持下列资料办理许可手续：", .duty, ["挖掘道路申请书", "规划部门的批准文件和有关设计文件", "道路施工作业及交通组织方案", "对原有设施的保护方案"]⟩
theorem rule_1d68ba7b3e30_30 (i : Nat) (e : Evidence) :
    review check_1d68ba7b3e30_30 i e = positive check_1d68ba7b3e30_30.mode ↔
    e.scope check_1d68ba7b3e30_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d68ba7b3e30_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d68ba7b3e30_30 i e
example : tests check_1d68ba7b3e30_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十二条（节选）　综合督导和专项督导应当按照下列程序进行：（一）教育督导机构在实施督导前向被督导对象发出督导通知书；（二）被督导对象按照督导通知书的要求，进行自查自评，写出自评报告，向教育督导机构报送有关材料；（三）教育督导机构实施督导；（四）教育督导机构在督导结束后向被管导对象和有关部门送达教育督导报告。
按项核对办理要求
-/
def check_193bb6ef1ee3_12 : Rule :=
  ⟨"综合督导和专项督导应当按照下列程序进行：", .duty, ["教育督导机构在实施督导前向被督导对象发出督导通知书", "被督导对象按照督导通知书的要求，进行自查自评，写出自评报告，向教育督导机构报送有关材料", "教育督导机构实施督导", "教育督导机构在督导结束后向被管导对象和有关部门送达教育督导报告"]⟩
theorem rule_193bb6ef1ee3_12 (i : Nat) (e : Evidence) :
    review check_193bb6ef1ee3_12 i e = positive check_193bb6ef1ee3_12.mode ↔
    e.scope check_193bb6ef1ee3_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_193bb6ef1ee3_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_193bb6ef1ee3_12 i e
example : tests check_193bb6ef1ee3_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第八条（节选）　既有多层住宅增设电梯所需资金，可以通过下列方式筹集:（一）由业主根据所在楼层等因素，按照文明、和谐、合理的邻里互助原则，通过友好协商按一定分摊比例共同出资；（二）业主可参照大修住房提取使用住房公积金的有关规定提取个人住房公积金账户资金；（三）财政补助资金；（四）吸收社会投资及其他合法来源资金。
按项核对可选方式
-/
def check_42993a6cb260_8 : Rule :=
  ⟨"既有多层住宅增设电梯所需资金，可以通过下列方式筹集:", .option, ["由业主根据所在楼层等因素，按照文明、和谐、合理的邻里互助原则，通过友好协商按一定分摊比例共同出资", "业主可参照大修住房提取使用住房公积金的有关规定提取个人住房公积金账户资金", "财政补助资金", "吸收社会投资及其他合法来源资金"]⟩
theorem rule_42993a6cb260_8 (i : Nat) (e : Evidence) :
    review check_42993a6cb260_8 i e = positive check_42993a6cb260_8.mode ↔
    e.scope check_42993a6cb260_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_42993a6cb260_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_42993a6cb260_8 i e
example : tests check_42993a6cb260_8 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第八条（节选）　村集体收益，按照下列顺序分配:（一）提取公积金；（二）提取公益金；（三）提取福利费；（四）向投资者分利；（五）村民分配；（六）其他。
按项核对办理规定
-/
def check_d3bbc6e4d1fc_8 : Rule :=
  ⟨"村集体收益，按照下列顺序分配:", .standard, ["提取公积金", "提取公益金", "提取福利费", "向投资者分利", "村民分配", "其他"]⟩
theorem rule_d3bbc6e4d1fc_8 (i : Nat) (e : Evidence) :
    review check_d3bbc6e4d1fc_8 i e = positive check_d3bbc6e4d1fc_8.mode ↔
    e.scope check_d3bbc6e4d1fc_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3bbc6e4d1fc_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3bbc6e4d1fc_8 i e
example : tests check_d3bbc6e4d1fc_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十六条（节选）　下列事项必须经村民会议或者召集村民代表开会讨论通过:（一）数额较大的财务开支；（二）数额较大的生产经营项目投资；（三）数额较大的举债、抵押；（四）对数额较大的借款提供担保；（五）对认定无法收回的应收款；（六）资金管理中的其他重大事项。
按项核对办理要求
-/
def check_d3bbc6e4d1fc_16 : Rule :=
  ⟨"下列事项必须经村民会议或者召集村民代表开会讨论通过:", .duty, ["数额较大的财务开支", "数额较大的生产经营项目投资", "数额较大的举债、抵押", "对数额较大的借款提供担保", "对认定无法收回的应收款", "资金管理中的其他重大事项"]⟩
theorem rule_d3bbc6e4d1fc_16 (i : Nat) (e : Evidence) :
    review check_d3bbc6e4d1fc_16 i e = positive check_d3bbc6e4d1fc_16.mode ↔
    e.scope check_d3bbc6e4d1fc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3bbc6e4d1fc_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3bbc6e4d1fc_16 i e
example : tests check_d3bbc6e4d1fc_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三十三条（节选）　村民委员会应当建立财务公开制度，按照下列规定将财务活动及有关账目如实公布，接受村民监督:（一）年初公布财务计划；（二）每月或者每季度公布一次各项收入、支出情况；（三）年末公布各项财产、债权债务、收益公配、农户承担的集资款，水费、电费、劳动积累工和义务工及以资代劳等情况；（四）对多数村民或者民主理财小组要求公开的专项财务活动，应当及时单独公布；（五）重要的财务活动应当及时逐项、逐笔公布。
按项核对办理要求
-/
def check_d3bbc6e4d1fc_33 : Rule :=
  ⟨"村民委员会应当建立财务公开制度，按照下列规定将财务活动及有关账目如实公布，接受村民监督:", .duty, ["年初公布财务计划", "每月或者每季度公布一次各项收入、支出情况", "年末公布各项财产、债权债务、收益公配、农户承担的集资款，水费、电费、劳动积累工和义务工及以资代劳等情况", "对多数村民或者民主理财小组要求公开的专项财务活动，应当及时单独公布", "重要的财务活动应当及时逐项、逐笔公布"]⟩
theorem rule_d3bbc6e4d1fc_33 (i : Nat) (e : Evidence) :
    review check_d3bbc6e4d1fc_33 i e = positive check_d3bbc6e4d1fc_33.mode ↔
    e.scope check_d3bbc6e4d1fc_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3bbc6e4d1fc_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3bbc6e4d1fc_33 i e
example : tests check_d3bbc6e4d1fc_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第九条（节选）　综合档案馆可以为济南籍和曾经在济南工作过的具有一定影响的下列人员建立人物档案：（一）获得国际组织荣誉称号的；（二）中央党的机关和国家机关授予荣誉称号的；（三）在科学技术领域做出突出贡献的；（四）全国著名的社会活动家、文学家、艺术家、企业家、民间艺（匠）人等。
按项核对可选方式
-/
def check_ccc88742b8a6_9 : Rule :=
  ⟨"综合档案馆可以为济南籍和曾经在济南工作过的具有一定影响的下列人员建立人物档案：", .option, ["获得国际组织荣誉称号的", "中央党的机关和国家机关授予荣誉称号的", "在科学技术领域做出突出贡献的", "全国著名的社会活动家、文学家、艺术家、企业家、民间艺（匠）人等"]⟩
theorem rule_ccc88742b8a6_9 (i : Nat) (e : Evidence) :
    review check_ccc88742b8a6_9 i e = positive check_ccc88742b8a6_9.mode ↔
    e.scope check_ccc88742b8a6_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccc88742b8a6_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ccc88742b8a6_9 i e
example : tests check_ccc88742b8a6_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十二条（节选）　管理责任人应当按照下列规定设置、配足生活垃圾分类收集容器：（一）办公场所、住宅小区和农村居住区域生活垃圾投放点应当设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器，在其它公共区域可以成组设置生活垃圾分类收集容器；（二）公共场所应当根据需要设置可回收物、厨余垃圾、其他垃圾收集容器；（三）生产和经营场所根据生活垃圾产生情况，设置相应的生活垃圾收集容器。
按项核对办理要求
-/
def check_5792722dfe78_22 : Rule :=
  ⟨"管理责任人应当按照下列规定设置、配足生活垃圾分类收集容器：", .duty, ["办公场所、住宅小区和农村居住区域生活垃圾投放点应当设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器，在其它公共区域可以成组设置生活垃圾分类收集容器", "公共场所应当根据需要设置可回收物、厨余垃圾、其他垃圾收集容器", "生产和经营场所根据生活垃圾产生情况，设置相应的生活垃圾收集容器"]⟩
theorem rule_5792722dfe78_22 (i : Nat) (e : Evidence) :
    review check_5792722dfe78_22 i e = positive check_5792722dfe78_22.mode ↔
    e.scope check_5792722dfe78_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5792722dfe78_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5792722dfe78_22 i e
example : tests check_5792722dfe78_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十七条（节选）　架空电力线路的杆、塔基础占用土地的面积，按照以下规定计算:(一)塔以其基础外露部分外侧向外延伸一米所形成的四边形；(二)拉线杆、塔的主坑和拉线坑，以每坑二至三平方米；(三)用以保护杆、塔基础的围堰或者挡土墙，以其实际占用面积。
按项核对办理规定
-/
def check_65a54c721f6f_17 : Rule :=
  ⟨"架空电力线路的杆、塔基础占用土地的面积，按照以下规定计算:", .standard, ["塔以其基础外露部分外侧向外延伸一米所形成的四边形", "拉线杆、塔的主坑和拉线坑，以每坑二至三平方米", "用以保护杆、塔基础的围堰或者挡土墙，以其实际占用面积"]⟩
theorem rule_65a54c721f6f_17 (i : Nat) (e : Evidence) :
    review check_65a54c721f6f_17 i e = positive check_65a54c721f6f_17.mode ↔
    e.scope check_65a54c721f6f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65a54c721f6f_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65a54c721f6f_17 i e
example : tests check_65a54c721f6f_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十三条（节选）　单位和个人从事下列活动，应当制定安全措施并经县级以上人民政府电力行政主管部门同意：（一）在架空电力线路保护区和电力电缆线路保护区内从事起重机械施工作业，或者进行农田水利基本建设及打桩、钻探、挖掘等作业；（二）与架空电力导线的垂直距离小于国家规定安全距离的或者超过四米高度的运输机械及装载物通过架空电力线路保护区。
按项核对办理要求
-/
def check_65a54c721f6f_43 : Rule :=
  ⟨"单位和个人从事下列活动，应当制定安全措施并经县级以上人民政府电力行政主管部门同意：", .duty, ["在架空电力线路保护区和电力电缆线路保护区内从事起重机械施工作业，或者进行农田水利基本建设及打桩、钻探、挖掘等作业", "与架空电力导线的垂直距离小于国家规定安全距离的或者超过四米高度的运输机械及装载物通过架空电力线路保护区"]⟩
theorem rule_65a54c721f6f_43 (i : Nat) (e : Evidence) :
    review check_65a54c721f6f_43 i e = positive check_65a54c721f6f_43.mode ↔
    e.scope check_65a54c721f6f_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65a54c721f6f_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65a54c721f6f_43 i e
example : tests check_65a54c721f6f_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三十二条（节选）　下列工程项目应当配套建设中水设施：（一）单体地上建筑面积二万平方米以上的宾馆、饭店、写字楼、商场及综合性服务设施；（二）地上总建筑面积三万平方米以上的机关、学校、科研单位和综合性文化、体育设施；（三）日中水回用量在七百五十立方米以上的住宅小区。
按项核对办理要求
-/
def check_284707f7a9b2_32 : Rule :=
  ⟨"下列工程项目应当配套建设中水设施：", .duty, ["单体地上建筑面积二万平方米以上的宾馆、饭店、写字楼、商场及综合性服务设施", "地上总建筑面积三万平方米以上的机关、学校、科研单位和综合性文化、体育设施", "日中水回用量在七百五十立方米以上的住宅小区"]⟩
theorem rule_284707f7a9b2_32 (i : Nat) (e : Evidence) :
    review check_284707f7a9b2_32 i e = positive check_284707f7a9b2_32.mode ↔
    e.scope check_284707f7a9b2_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_284707f7a9b2_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_284707f7a9b2_32 i e
example : tests check_284707f7a9b2_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十一条（节选）　各类档案按下列规定进行整理：（一）文书档案先按年度，后按问题分类整理；（二）科学研究档案按课题整理，基本建设档案按工程项目整理，产品、设备仪器档案按型号整理；（三）会计档案先按凭证、报表、账簿形式，再按保管期限，最后按年度分类整理；（四）村民档案以户为单位，一人一表或一册，一户一袋或一盒进行整理；（五）声像档案及奖状、奖旗、奖杯、奖章按载体形式分别整理。
按项核对办理规定
-/
def check_3e43724c290b_11 : Rule :=
  ⟨"各类档案按下列规定进行整理：", .standard, ["文书档案先按年度，后按问题分类整理", "科学研究档案按课题整理，基本建设档案按工程项目整理，产品、设备仪器档案按型号整理", "会计档案先按凭证、报表、账簿形式，再按保管期限，最后按年度分类整理", "村民档案以户为单位，一人一表或一册，一户一袋或一盒进行整理", "声像档案及奖状、奖旗、奖杯、奖章按载体形式分别整理"]⟩
theorem rule_3e43724c290b_11 (i : Nat) (e : Evidence) :
    review check_3e43724c290b_11 i e = positive check_3e43724c290b_11.mode ↔
    e.scope check_3e43724c290b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e43724c290b_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3e43724c290b_11 i e
example : tests check_3e43724c290b_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
