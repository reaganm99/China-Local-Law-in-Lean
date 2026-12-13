import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十八条（节选）　每年年底前，省人民政府、省监察委员会、省高级人民法院、省人民检察院向省人大常委会提出下一年度需要由省人大常委会讨论、决定的重大事项的建议议题。
明列经办方与办理记录
-/
def check_3f32698cdd79_18 : Rule :=
  ⟨"每年年底前，省人民政府、省监察委员会、省高级人民法院、省人民检察院向省人大常委会提出下一年度需要", "省人大常委会", .listed, "讨论、决定的重大事项的建议议题"⟩
theorem rule_3f32698cdd79_18 (e : Evidence) :
    recorded check_3f32698cdd79_18 e = true ↔ e.inScope check_3f32698cdd79_18.context = true ∧
      e.sameMatter = true ∧ required check_3f32698cdd79_18 e :=
  recorded_iff check_3f32698cdd79_18 e
example : tests check_3f32698cdd79_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十二条（节选）　专项规划由有关部门按照职责，以发展规划确定的特定领域为对象编制。
明列经办方与办理记录
-/
def check_d8803f276de1_12 : Rule :=
  ⟨"专项规划", "有关部门", .listed, "按照职责，以发展规划确定的特定领域为对象编制"⟩
theorem rule_d8803f276de1_12 (e : Evidence) :
    recorded check_d8803f276de1_12 e = true ↔ e.inScope check_d8803f276de1_12.context = true ∧
      e.sameMatter = true ∧ required check_d8803f276de1_12 e :=
  recorded_iff check_d8803f276de1_12 e
example : tests check_d8803f276de1_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十九条（节选）　在安阳殷墟保护范围和建设控制地带内开展考古发掘工作，应当严格按照文物保护有关法律、法规的规定办理审批手续，并由具有考古发掘资质的考古发掘单位按照国家规定的田野考古工作规程实施。
明列经办方与办理记录
-/
def check_76fb7f13717f_19 : Rule :=
  ⟨"在安阳殷墟保护范围和建设控制地带内开展考古发掘工作，应当严格按照文物保护有关法律、法规的规定办理审批手续，并", "具有考古发掘资质的考古发掘单位", .listed, "按照国家规定的田野考古工作规程实施"⟩
theorem rule_76fb7f13717f_19 (e : Evidence) :
    recorded check_76fb7f13717f_19 e = true ↔ e.inScope check_76fb7f13717f_19.context = true ∧
      e.sameMatter = true ∧ required check_76fb7f13717f_19 e :=
  recorded_iff check_76fb7f13717f_19 e
example : tests check_76fb7f13717f_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十九条（节选）　农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，由县级以上人民政府农业农村主管部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。
明列经办方与办理记录
-/
def check_c587b7d92cc5_69 : Rule :=
  ⟨"农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，", "县级以上人民政府农业农村主管部门", .listed, "责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋"⟩
theorem rule_c587b7d92cc5_69 (e : Evidence) :
    recorded check_c587b7d92cc5_69 e = true ↔ e.inScope check_c587b7d92cc5_69.context = true ∧
      e.sameMatter = true ∧ required check_c587b7d92cc5_69 e :=
  recorded_iff check_c587b7d92cc5_69 e
example : tests check_c587b7d92cc5_69 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十六条（节选）　广播电台、电视台、有线广播电视站终止，应当按原审批程序报批，其许可证由原审批部门收回。
明列经办方与办理记录
-/
def check_ea0cb3dc4372_16 : Rule :=
  ⟨"广播电台、电视台、有线广播电视站终止，应当按原审批程序报批，其许可证", "原审批部门", .listed, "收回"⟩
theorem rule_ea0cb3dc4372_16 (e : Evidence) :
    recorded check_ea0cb3dc4372_16 e = true ↔ e.inScope check_ea0cb3dc4372_16.context = true ∧
      e.sameMatter = true ∧ required check_ea0cb3dc4372_16 e :=
  recorded_iff check_ea0cb3dc4372_16 e
example : tests check_ea0cb3dc4372_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十九条（节选）　因使用不符合产品质量标准和工程设计要求的建筑材料、设备及建筑构配件引起的工程质量问题，由责任方承担质量保修责任。
明列经办方与办理记录
-/
def check_904001405ac8_39 : Rule :=
  ⟨"因使用不符合产品质量标准和工程设计要求的建筑材料、设备及建筑构配件引起的工程质量问题，", "责任方", .listed, "承担质量保修责任"⟩
theorem rule_904001405ac8_39 (e : Evidence) :
    recorded check_904001405ac8_39 e = true ↔ e.inScope check_904001405ac8_39.context = true ∧
      e.sameMatter = true ∧ required check_904001405ac8_39 e :=
  recorded_iff check_904001405ac8_39 e
example : tests check_904001405ac8_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五十六条（节选）　有本条例第四十九条第（四）项行为或者不标明价格而高价收费的，由价格主管部门依法查处。
明列经办方与办理记录
-/
def check_c45a9b0f604d_56 : Rule :=
  ⟨"有本条例第四十九条第（四）项行为或者不标明价格而高价收费的，", "价格主管部门", .listed, "依法查处"⟩
theorem rule_c45a9b0f604d_56 (e : Evidence) :
    recorded check_c45a9b0f604d_56 e = true ↔ e.inScope check_c45a9b0f604d_56.context = true ∧
      e.sameMatter = true ∧ required check_c45a9b0f604d_56 e :=
  recorded_iff check_c45a9b0f604d_56 e
example : tests check_c45a9b0f604d_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五十七条（节选）　经营者不按规定或者拒绝开具发票、购货凭证、服务单据的，由税务部门依法查处。
明列经办方与办理记录
-/
def check_c45a9b0f604d_57 : Rule :=
  ⟨"经营者不按规定或者拒绝开具发票、购货凭证、服务单据的，", "税务部门", .listed, "依法查处"⟩
theorem rule_c45a9b0f604d_57 (e : Evidence) :
    recorded check_c45a9b0f604d_57 e = true ↔ e.inScope check_c45a9b0f604d_57.context = true ∧
      e.sameMatter = true ∧ required check_c45a9b0f604d_57 e :=
  recorded_iff check_c45a9b0f604d_57 e
example : tests check_c45a9b0f604d_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十四条（节选）　食盐的批发许可证和零售许可证分别由国家盐业主管机构和省盐业行政主管部门统一印制，分级核发和管理，并实行定期审验制度。
明列经办方与办理记录
-/
def check_8dffd0848354_24 : Rule :=
  ⟨"食盐的批发许可证和零售许可证分别", "国家盐业主管机构和省盐业行政主管部门", .listed, "统一印制，分级核发和管理，并实行定期审验制度"⟩
theorem rule_8dffd0848354_24 (e : Evidence) :
    recorded check_8dffd0848354_24 e = true ↔ e.inScope check_8dffd0848354_24.context = true ∧
      e.sameMatter = true ∧ required check_8dffd0848354_24 e :=
  recorded_iff check_8dffd0848354_24 e
example : tests check_8dffd0848354_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第二十二条（节选）　水价确定应当充分考虑水资源状况、经济社会发展水平、用户承受能力和促进节约用水等因素，由设区的市、县（市）人民政府按照权限制定水价标准。
明列经办方与办理记录
-/
def check_4e4c26197269_22 : Rule :=
  ⟨"水价确定应当充分考虑水资源状况、经济社会发展水平、用户承受能力和促进节约用水等因素，", "设区的市、县（市）人民政府", .listed, "按照权限制定水价标准"⟩
theorem rule_4e4c26197269_22 (e : Evidence) :
    recorded check_4e4c26197269_22 e = true ↔ e.inScope check_4e4c26197269_22.context = true ∧
      e.sameMatter = true ∧ required check_4e4c26197269_22 e :=
  recorded_iff check_4e4c26197269_22 e
example : tests check_4e4c26197269_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十条（节选）　强制检定由法定检定机构或者县级以上计量行政主管部门依法授权的检定机构承担。
备选经办方的同案记录
-/
def check_12406aee531a_20 : Rule :=
  ⟨"强制检定", "法定检定机构", .either "县级以上计量行政主管部门", "依法授权的检定机构承担"⟩
theorem rule_12406aee531a_20 (e : Evidence) :
    recorded check_12406aee531a_20 e = true ↔ e.inScope check_12406aee531a_20.context = true ∧
      e.sameMatter = true ∧ required check_12406aee531a_20 e :=
  recorded_iff check_12406aee531a_20 e
example : tests check_12406aee531a_20 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第十八条（节选）　未取得采矿许可证露天开采矿产资源的，由非法开采责任人承担生态修复责任。
明列经办方与办理记录
-/
def check_b8bf1e4c36dc_18 : Rule :=
  ⟨"未取得采矿许可证露天开采矿产资源的，", "非法开采责任人", .listed, "承担生态修复责任"⟩
theorem rule_b8bf1e4c36dc_18 (e : Evidence) :
    recorded check_b8bf1e4c36dc_18 e = true ↔ e.inScope check_b8bf1e4c36dc_18.context = true ∧
      e.sameMatter = true ∧ required check_b8bf1e4c36dc_18 e :=
  recorded_iff check_b8bf1e4c36dc_18 e
example : tests check_b8bf1e4c36dc_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
