import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三十三条（节选）　公共汽车、电车和轮渡的站点（码头）名称，由市城市公共客运交通管理机构根据地名管理的有关规定确定。
明列事项的承办核对
-/
def check_1af9c50b099a_33 : Rule :=
  ⟨"公共汽车、电车和轮渡的站点（码头）名称", .matter, "市城市公共客运交通管理机构根据地名管理的有关规定确定"⟩
theorem rule_1af9c50b099a_33 (e : Evidence) :
    review check_1af9c50b099a_33 e = .recorded ↔ e.scope check_1af9c50b099a_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1af9c50b099a_33 e = .yes ∧ e.office check_1af9c50b099a_33.handling = .yes ∧
      e.action check_1af9c50b099a_33.handling = .yes :=
  recorded_iff check_1af9c50b099a_33 e
example : tests check_1af9c50b099a_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十八条（节选）　擅自下挖建筑物内底层地面，由发现或者接到举报、投诉的城市管理相关部门予以制止。
明列事项的承办核对
-/
def check_3af3303b7a9b_58 : Rule :=
  ⟨"擅自下挖建筑物内底层地面", .matter, "发现或者接到举报、投诉的城市管理相关部门予以制止"⟩
theorem rule_3af3303b7a9b_58 (e : Evidence) :
    review check_3af3303b7a9b_58 e = .recorded ↔ e.scope check_3af3303b7a9b_58.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3af3303b7a9b_58 e = .yes ∧ e.office check_3af3303b7a9b_58.handling = .yes ∧
      e.action check_3af3303b7a9b_58.handling = .yes :=
  recorded_iff check_3af3303b7a9b_58 e
example : tests check_3af3303b7a9b_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十九条（节选）　在市人民政府划定的高污染燃料禁燃区内新（改、扩）建高污染燃料燃用设施或者使用高污染燃料的，由生态环境主管部门按照《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规的规定予以查处。
明示前提的承办核对
-/
def check_3af3303b7a9b_69 : Rule :=
  ⟨"在市人民政府划定的高污染燃料禁燃区内新（改、扩）建高污染燃料燃用设施或者使用高污染燃料的", .ifCase, "生态环境主管部门按照《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规的规定予以查处"⟩
theorem rule_3af3303b7a9b_69 (e : Evidence) :
    review check_3af3303b7a9b_69 e = .recorded ↔ e.scope check_3af3303b7a9b_69.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3af3303b7a9b_69 e = .yes ∧ e.office check_3af3303b7a9b_69.handling = .yes ∧
      e.action check_3af3303b7a9b_69.handling = .yes :=
  recorded_iff check_3af3303b7a9b_69 e
example : tests check_3af3303b7a9b_69 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十五条（节选）　确定置换的既有项目，由区人民政府与权属单位协商，将其置换至符合城乡规划的建设区内，或者依法实施土地储备。
明列事项的承办核对
-/
def check_2d0221cc7fc0_35 : Rule :=
  ⟨"确定置换的既有项目", .matter, "区人民政府与权属单位协商，将其置换至符合城乡规划的建设区内，或者依法实施土地储备"⟩
theorem rule_2d0221cc7fc0_35 (e : Evidence) :
    review check_2d0221cc7fc0_35 e = .recorded ↔ e.scope check_2d0221cc7fc0_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2d0221cc7fc0_35 e = .yes ∧ e.office check_2d0221cc7fc0_35.handling = .yes ∧
      e.action check_2d0221cc7fc0_35.handling = .yes :=
  recorded_iff check_2d0221cc7fc0_35 e
example : tests check_2d0221cc7fc0_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第七条（节选）　对认真执行本条例，为促进民族团结进步事业和保障少数民族合法权益做出显著成绩和贡献的集体、个人，由市、区人民政府给予表彰或奖励。
明列事项的承办核对
-/
def check_99f506cd5744_7 : Rule :=
  ⟨"对认真执行本条例，为促进民族团结进步事业和保障少数民族合法权益做出显著成绩和贡献的集体、个人", .matter, "市、区人民政府给予表彰或奖励"⟩
theorem rule_99f506cd5744_7 (e : Evidence) :
    review check_99f506cd5744_7 e = .recorded ↔ e.scope check_99f506cd5744_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_99f506cd5744_7 e = .yes ∧ e.office check_99f506cd5744_7.handling = .yes ∧
      e.action check_99f506cd5744_7.handling = .yes :=
  recorded_iff check_99f506cd5744_7 e
example : tests check_99f506cd5744_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十八条（节选）　适龄残疾未成年人不能接受普通教育的，由教育部门统筹安排进入特殊教育学校接受义务教育。
明示前提的承办核对
-/
def check_486b456528a5_58 : Rule :=
  ⟨"适龄残疾未成年人不能接受普通教育的", .ifCase, "教育部门统筹安排进入特殊教育学校接受义务教育"⟩
theorem rule_486b456528a5_58 (e : Evidence) :
    review check_486b456528a5_58 e = .recorded ↔ e.scope check_486b456528a5_58.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_486b456528a5_58 e = .yes ∧ e.office check_486b456528a5_58.handling = .yes ∧
      e.action check_486b456528a5_58.handling = .yes :=
  recorded_iff check_486b456528a5_58 e
example : tests check_486b456528a5_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十三条（节选）　单位或个人认真执行本条例，向国家捐赠重要档案、珍贵档案，或在档案工作中取得显著成绩的，由市、区人民政府及其档案行政管理部门或有关部门以及本单位给予表彰或奖励。
明示前提的承办核对
-/
def check_2b7db9dc2ddb_23 : Rule :=
  ⟨"单位或个人认真执行本条例，向国家捐赠重要档案、珍贵档案，或在档案工作中取得显著成绩的", .ifCase, "市、区人民政府及其档案行政管理部门或有关部门以及本单位给予表彰或奖励"⟩
theorem rule_2b7db9dc2ddb_23 (e : Evidence) :
    review check_2b7db9dc2ddb_23 e = .recorded ↔ e.scope check_2b7db9dc2ddb_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2b7db9dc2ddb_23 e = .yes ∧ e.office check_2b7db9dc2ddb_23.handling = .yes ∧
      e.action check_2b7db9dc2ddb_23.handling = .yes :=
  recorded_iff check_2b7db9dc2ddb_23 e
example : tests check_2b7db9dc2ddb_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十三条（节选）　法律援助机构不依法履行法律援助职责，律师事务所、公证机构和基层法律服务所不支持其法律服务人员履行法律援助义务的，由司法行政部门或者律师协会等组织及时调查并依法作出处理。
明示前提的承办核对
-/
def check_f08b8d734dc0_33 : Rule :=
  ⟨"法律援助机构不依法履行法律援助职责，律师事务所、公证机构和基层法律服务所不支持其法律服务人员履行法律援助义务的", .ifCase, "司法行政部门或者律师协会等组织及时调查并依法作出处理"⟩
theorem rule_f08b8d734dc0_33 (e : Evidence) :
    review check_f08b8d734dc0_33 e = .recorded ↔ e.scope check_f08b8d734dc0_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f08b8d734dc0_33 e = .yes ∧ e.office check_f08b8d734dc0_33.handling = .yes ∧
      e.action check_f08b8d734dc0_33.handling = .yes :=
  recorded_iff check_f08b8d734dc0_33 e
example : tests check_f08b8d734dc0_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十六条（节选）　开发区内企业确需从市外迁入职工的，由企业报经开发区管委会同意，按有关规定办理职工及其配偶、子女迁入开发区的户口手续。
明示前提的承办核对
-/
def check_159c8e3f5e67_36 : Rule :=
  ⟨"开发区内企业确需从市外迁入职工的", .ifCase, "企业报经开发区管委会同意，按有关规定办理职工及其配偶、子女迁入开发区的户口手续"⟩
theorem rule_159c8e3f5e67_36 (e : Evidence) :
    review check_159c8e3f5e67_36 e = .recorded ↔ e.scope check_159c8e3f5e67_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_159c8e3f5e67_36 e = .yes ∧ e.office check_159c8e3f5e67_36.handling = .yes ∧
      e.action check_159c8e3f5e67_36.handling = .yes :=
  recorded_iff check_159c8e3f5e67_36 e
example : tests check_159c8e3f5e67_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
