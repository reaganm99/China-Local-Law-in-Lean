import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十二条（节选）　省人大常委会主任会议督办建议由主任会议成员分别牵头,采取专题视察、听取汇报、查阅资料等方式进行督办。
列明手段与对应事项核对
-/
def check_50fde4d989b9_42 : Rule :=
  ⟨"省人大常委会主任会议督办建议由主任会议成员分别牵头,采取", ["专题视察", "听取汇报", "查阅资料"], "方式", "进行督办"⟩
theorem rule_50fde4d989b9_42 (e : Evidence) :
    review check_50fde4d989b9_42 e = .listed ↔ matched check_50fde4d989b9_42 e :=
  listed_iff check_50fde4d989b9_42 e
example : tests check_50fde4d989b9_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第二十六条（节选）　鼓励支持单位和个人保护传承、开发利用农耕文化，深入挖掘农耕文化丰富内涵，通过馆藏展示、农事体验、艺术加工等方式，展示传统农业生产设施设备，
列明手段与对应事项核对
-/
def check_e4d9db9a20ae_26 : Rule :=
  ⟨"鼓励支持单位和个人保护传承、开发利用农耕文化，深入挖掘农耕文化丰富内涵，通过", ["馆藏展示", "农事体验", "艺术加工"], "方式", "展示传统农业生产设施设备"⟩
theorem rule_e4d9db9a20ae_26 (e : Evidence) :
    review check_e4d9db9a20ae_26 e = .listed ↔ matched check_e4d9db9a20ae_26 e :=
  listed_iff check_e4d9db9a20ae_26 e
example : tests check_e4d9db9a20ae_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二十一条（节选）　供销合作社通过兴办农民专业合作社、培育涉农骨干龙头企业、促进行业协会建设、创办农村综合服务组织、参与农村金融业务等途径，强化为农服务功能。
列明手段与对应事项核对
-/
def check_8cb4a4378733_21 : Rule :=
  ⟨"供销合作社通过", ["兴办农民专业合作社", "培育涉农骨干龙头企业", "促进行业协会建设", "创办农村综合服务组织", "参与农村金融业务"], "途径", "强化为农服务功能"⟩
theorem rule_8cb4a4378733_21 (e : Evidence) :
    review check_8cb4a4378733_21 e = .listed ↔ matched check_8cb4a4378733_21 e :=
  listed_iff check_8cb4a4378733_21 e
example : tests check_8cb4a4378733_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十一条（节选）　市政公用事业主管部门和其他相关部门依据有关法律、法规、规范、标准和特许经营协议，采取定期检查、随机抽查等方式，每年对特许经营企业的产品和服务质量、机构运行管理情况进行综合考核，
列明手段与对应事项核对
-/
def check_68dfe638cb55_31 : Rule :=
  ⟨"市政公用事业主管部门和其他相关部门依据有关法律、法规、规范、标准和特许经营协议，采取", ["定期检查", "随机抽查"], "方式", "每年对特许经营企业的产品和服务质量、机构运行管理情况进行综合考核"⟩
theorem rule_68dfe638cb55_31 (e : Evidence) :
    review check_68dfe638cb55_31 e = .listed ↔ matched check_68dfe638cb55_31 e :=
  listed_iff check_68dfe638cb55_31 e
example : tests check_68dfe638cb55_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十一条（节选）　科技部门会同金融管理、发展改革、财政等部门，可以运用财政资助、贷款贴息、奖励等方式，引导银行、证券、保险等金融机构以及天使投资、风险投资、私募股权投资机构为民营经济创新主体提供融资支持和金融服务。
可选手段及所属事项核对
-/
def check_8717252db81a_31 : Rule :=
  ⟨"科技部门会同金融管理、发展改革、财政等部门，可以运用", ["财政资助", "贷款贴息", "奖励"], "方式", "引导银行、证券、保险等金融机构以及天使投资、风险投资、私募股权投资机构为民营经济创新主体提供融资支持和金融服务"⟩
theorem rule_8717252db81a_31 (e : Evidence) :
    review check_8717252db81a_31 e = .listed ↔ matched check_8717252db81a_31 e :=
  listed_iff check_8717252db81a_31 e
example : tests check_8717252db81a_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第九条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会以及其他有关人民团体、社会组织，应当通过搭建公益平台、开展创建活动、组建志愿服务队、培养社会工作者等方式，组织引导社会力量对未成年人开展法治宣传教育、关爱保护、安置帮教等活动。
办理要求中的列举方式核对
-/
def check_6cdc7d1cd61b_9 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会以及其他有关人民团体、社会组织，应当通过", ["搭建公益平台", "开展创建活动", "组建志愿服务队", "培养社会工作者"], "方式", "组织引导社会力量对未成年人开展法治宣传教育、关爱保护、安置帮教等活动"⟩
theorem rule_6cdc7d1cd61b_9 (e : Evidence) :
    review check_6cdc7d1cd61b_9 e = .listed ↔ matched check_6cdc7d1cd61b_9 e :=
  listed_iff check_6cdc7d1cd61b_9 e
example : tests check_6cdc7d1cd61b_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
