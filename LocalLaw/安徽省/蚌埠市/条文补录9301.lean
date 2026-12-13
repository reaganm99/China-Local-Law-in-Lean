import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三十五条（节选）　物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业服务区域，并按照法律、法规规定和合同约定，向业主委员会或者其他代管单位移交下列资料和财物：（一）本条例第二十六条规定的资料；（二）物业服务期间形成的有关物业及设施设备改造、维修、运行、保养的有关资料及物业服务档案；（三）物业服务用房和物业共用部位、共用设施设备；（四）清算预收、代收的有关费用及相关账册、票据；（五）由前期物业管理开办费购买的物业办公设备等固定资产；（六）物业费中单列的未使用完的资金；（七）法律、法规规定的应当移交的其他事项。
按项核对办理要求
-/
def check_95f0f617c283_35 : Rule :=
  ⟨"物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业服务区域，并按照法律、法规规定和合同约定，向业主委员会或者其他代管单位移交下列资料和财物：", .duty, ["本条例第二十六条规定的资料", "物业服务期间形成的有关物业及设施设备改造、维修、运行、保养的有关资料及物业服务档案", "物业服务用房和物业共用部位、共用设施设备", "清算预收、代收的有关费用及相关账册、票据", "由前期物业管理开办费购买的物业办公设备等固定资产", "物业费中单列的未使用完的资金", "法律、法规规定的应当移交的其他事项"]⟩
theorem rule_95f0f617c283_35 (i : Nat) (e : Evidence) :
    review check_95f0f617c283_35 i e = positive check_95f0f617c283_35.mode ↔
    e.scope check_95f0f617c283_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95f0f617c283_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95f0f617c283_35 i e
example : tests check_95f0f617c283_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十三条（节选）　绿化保护管理责任按照下列规定确定：（一）政府投资的绿地，由市、县（区）城镇绿化主管部门或者相关单位负责；（二）单位或者个人投资的绿地，由产权人或者经营管理者负责；（三）居住区的绿地，由所在地县（区）人民政府、开发区管理机构的街道办事处、社区或者物业服务企业负责；（四）建设项目用地范围内保留的绿地在建设期间由建设单位负责。
按项核对办理规定
-/
def check_28538618fb8a_23 : Rule :=
  ⟨"绿化保护管理责任按照下列规定确定：", .standard, ["政府投资的绿地，由市、县（区）城镇绿化主管部门或者相关单位负责", "单位或者个人投资的绿地，由产权人或者经营管理者负责", "居住区的绿地，由所在地县（区）人民政府、开发区管理机构的街道办事处、社区或者物业服务企业负责", "建设项目用地范围内保留的绿地在建设期间由建设单位负责"]⟩
theorem rule_28538618fb8a_23 (i : Nat) (e : Evidence) :
    review check_28538618fb8a_23 i e = positive check_28538618fb8a_23.mode ↔
    e.scope check_28538618fb8a_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28538618fb8a_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_28538618fb8a_23 i e
example : tests check_28538618fb8a_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第九条（节选）　在大遗址保护范围和建设控制地带内，任何组织或者个人不得进行法律法规禁止以及可能影响大遗址安全及其环境的下列活动：（一）种植危害地下文物安全的深根性树木；（二）取土、打井、挖建沟渠池塘、平整土丘、深翻土地、建坟、修墓；（三）建设危害文物安全或者破坏大遗址历史风貌的农业设施；（四）其他可能影响大遗址安全及其环境的活动。
按项核对明列禁止
-/
def check_6d5f6a366d15_9 : Rule :=
  ⟨"在大遗址保护范围和建设控制地带内，任何组织或者个人不得进行法律法规禁止以及可能影响大遗址安全及其环境的下列活动：", .ban, ["种植危害地下文物安全的深根性树木", "取土、打井、挖建沟渠池塘、平整土丘、深翻土地、建坟、修墓", "建设危害文物安全或者破坏大遗址历史风貌的农业设施", "其他可能影响大遗址安全及其环境的活动"]⟩
theorem rule_6d5f6a366d15_9 (i : Nat) (e : Evidence) :
    review check_6d5f6a366d15_9 i e = positive check_6d5f6a366d15_9.mode ↔
    e.scope check_6d5f6a366d15_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6d5f6a366d15_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6d5f6a366d15_9 i e
example : tests check_6d5f6a366d15_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第七条（节选）　鼓励和引导公民、法人和其他组织通过下列方式，依法参与、支持非物质文化遗产工作：（一）设立非物质文化遗产展示和传承场所；（二）将持有的非物质文化遗产实物和资料捐赠或者委托给政府设立的公共文化机构收藏、保管、展出；（三）捐赠、资助或者设立基金会；（四）参加志愿服务。
按项核对政策支持
-/
def check_c1217b4f2188_7 : Rule :=
  ⟨"鼓励和引导公民、法人和其他组织通过下列方式，依法参与、支持非物质文化遗产工作：", .support, ["设立非物质文化遗产展示和传承场所", "将持有的非物质文化遗产实物和资料捐赠或者委托给政府设立的公共文化机构收藏、保管、展出", "捐赠、资助或者设立基金会", "参加志愿服务"]⟩
theorem rule_c1217b4f2188_7 (i : Nat) (e : Evidence) :
    review check_c1217b4f2188_7 i e = positive check_c1217b4f2188_7.mode ↔
    e.scope check_c1217b4f2188_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1217b4f2188_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1217b4f2188_7 i e
example : tests check_c1217b4f2188_7 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十一条（节选）　保护单位应当履行法律、法规规定的职责，并享有下列权利：（一）传授、展示技艺，开展文艺创作、学术研究等活动；（二）依法向他人提供其掌握的知识、技艺以及有关原始资料、文献、实物、场所等，并获得相应报酬；（三）申请获得项目保护经费；（四）提出非物质文化遗产工作的意见、建议。
按项核对权利行使
-/
def check_c1217b4f2188_11 : Rule :=
  ⟨"保护单位应当履行法律、法规规定的职责，并享有下列权利：", .right, ["传授、展示技艺，开展文艺创作、学术研究等活动", "依法向他人提供其掌握的知识、技艺以及有关原始资料、文献、实物、场所等，并获得相应报酬", "申请获得项目保护经费", "提出非物质文化遗产工作的意见、建议"]⟩
theorem rule_c1217b4f2188_11 (i : Nat) (e : Evidence) :
    review check_c1217b4f2188_11 i e = positive check_c1217b4f2188_11.mode ↔
    e.scope check_c1217b4f2188_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1217b4f2188_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1217b4f2188_11 i e
example : tests check_c1217b4f2188_11 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十三条（节选）　市、县、区人民政府文化行政主管部门应当按照下列规定，对非物质文化遗产代表性项目实行分级保护：（一）对国家级非物质文化遗产代表性项目实行重点保护，编制专项规划，配套单项扶持资金，设立专门展示场所，为国家级代表性传承人设立个人工作室；（二）对省级非物质文化遗产代表性项目，根据需要，设立专门展示场所，为省级代表性传承人设立个人工作室；（三）对市级、县区级非物质文化遗产代表性项目、代表性传承人，按照非物质文化遗产保护专项规划实行保护。
按项核对办理要求
-/
def check_c1217b4f2188_13 : Rule :=
  ⟨"市、县、区人民政府文化行政主管部门应当按照下列规定，对非物质文化遗产代表性项目实行分级保护：", .duty, ["对国家级非物质文化遗产代表性项目实行重点保护，编制专项规划，配套单项扶持资金，设立专门展示场所，为国家级代表性传承人设立个人工作室", "对省级非物质文化遗产代表性项目，根据需要，设立专门展示场所，为省级代表性传承人设立个人工作室", "对市级、县区级非物质文化遗产代表性项目、代表性传承人，按照非物质文化遗产保护专项规划实行保护"]⟩
theorem rule_c1217b4f2188_13 (i : Nat) (e : Evidence) :
    review check_c1217b4f2188_13 i e = positive check_c1217b4f2188_13.mode ↔
    e.scope check_c1217b4f2188_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1217b4f2188_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1217b4f2188_13 i e
example : tests check_c1217b4f2188_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十五条（节选）　代表性传承人应当履行法律、法规规定的义务，并享有下列权利：（一）传授、展示技艺；（二）开展讲学、文艺创作和学术研究等活动；（三）提出非物质文化遗产工作的意见、建议；（四）申请传承活动经费；（五）获得补助和奖励；（六）其他与非物质文化遗产传承相关的权利。
按项核对权利行使
-/
def check_c1217b4f2188_15 : Rule :=
  ⟨"代表性传承人应当履行法律、法规规定的义务，并享有下列权利：", .right, ["传授、展示技艺", "开展讲学、文艺创作和学术研究等活动", "提出非物质文化遗产工作的意见、建议", "申请传承活动经费", "获得补助和奖励", "其他与非物质文化遗产传承相关的权利"]⟩
theorem rule_c1217b4f2188_15 (i : Nat) (e : Evidence) :
    review check_c1217b4f2188_15 i e = positive check_c1217b4f2188_15.mode ↔
    e.scope check_c1217b4f2188_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1217b4f2188_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1217b4f2188_15 i e
example : tests check_c1217b4f2188_15 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第二十八条（节选）　在景区内进行下列活动，应当经风景名胜区管理机构审核后，依照法律、法规的规定报主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）开展水上训练、比赛；（四）改变水资源、水环境自然状态的活动；（五）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_71a5902281b4_28 : Rule :=
  ⟨"在景区内进行下列活动，应当经风景名胜区管理机构审核后，依照法律、法规的规定报主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "开展水上训练、比赛", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_71a5902281b4_28 (i : Nat) (e : Evidence) :
    review check_71a5902281b4_28 i e = positive check_71a5902281b4_28.mode ↔
    e.scope check_71a5902281b4_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_71a5902281b4_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_71a5902281b4_28 i e
example : tests check_71a5902281b4_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
