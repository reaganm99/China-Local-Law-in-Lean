import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十二条（节选）　历史城区、历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段的保护责任人应当履行以下职责：（一）保持传统格局、空间尺度、历史风貌，保护与其相依存的自然景观和环境要素的完整性；（二）改善基础设施、公共服务设施和居住环境；（三）保持保护范围内环境的整洁美观；（四）发掘、展示历史文化和景观价值；（五）采取有效措施做好消防、防盗、防灾、减灾等安全工作；（六）组织开展日常巡查，发现危害历史文化遗产的行为及时制止，并告知有关部门；（七）法律法规规定的其他保护责任。
清单义务适用
-/
def check_5a7a2972cd09_22 : Rule := ⟨.duty, "历史城区、历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段的保护责任人应当履行以下职责：", ["保持传统格局、空间尺度、历史风貌，保护与其相依存的自然景观和环境要素的完整性", "改善基础设施、公共服务设施和居住环境", "保持保护范围内环境的整洁美观", "发掘、展示历史文化和景观价值", "采取有效措施做好消防、防盗、防灾、减灾等安全工作", "组织开展日常巡查，发现危害历史文化遗产的行为及时制止，并告知有关部门", "法律法规规定的其他保护责任"]⟩
theorem rule_5a7a2972cd09_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a7a2972cd09_22.items[k]? = some s) (a : eligible e s) :
    review check_5a7a2972cd09_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5a7a2972cd09_22 e k s h a
example : tests check_5a7a2972cd09_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十三条（节选）　历史建筑的保护责任人应当履行以下职责：（一）开展日常维护和修缮；（二）保持原有的高度、体量、外观形象及色彩等；（三）保障结构安全，协助有关部门确保消防、防灾等设施和设备正常使用，发现险情及时采取措施排除安全隐患，并向所在地乡镇人民政府、街道办事处或者相关管理部门报告；（四）法律法规规定的其他保护责任。
清单义务适用
-/
def check_5a7a2972cd09_23 : Rule := ⟨.duty, "历史建筑的保护责任人应当履行以下职责：", ["开展日常维护和修缮", "保持原有的高度、体量、外观形象及色彩等", "保障结构安全，协助有关部门确保消防、防灾等设施和设备正常使用，发现险情及时采取措施排除安全隐患，并向所在地乡镇人民政府、街道办事处或者相关管理部门报告", "法律法规规定的其他保护责任"]⟩
theorem rule_5a7a2972cd09_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a7a2972cd09_23.items[k]? = some s) (a : eligible e s) :
    review check_5a7a2972cd09_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5a7a2972cd09_23 e k s h a
example : tests check_5a7a2972cd09_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十一条（节选）　在道路停车泊位内停放机动车，还应当遵守以下规定：（一）按照规定的时段停放；（二）大、中型车辆不得在小型车泊位停放，超高、超宽、超长车辆不得使用道路停车泊位停放。
清单义务适用
-/
def check_5464e99e9e12_31 : Rule := ⟨.duty, "在道路停车泊位内停放机动车，还应当遵守以下规定：", ["按照规定的时段停放", "大、中型车辆不得在小型车泊位停放，超高、超宽、超长车辆不得使用道路停车泊位停放"]⟩
theorem rule_5464e99e9e12_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_5464e99e9e12_31.items[k]? = some s) (a : eligible e s) :
    review check_5464e99e9e12_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5464e99e9e12_31 e k s h a
example : tests check_5464e99e9e12_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第十二条（节选）　设置招牌应当遵守以下规定：（一）一店一匾，一楼一品；（二）名称与营业证照、注册商标相符；（三）与建（构）筑物风格以及周边环境相协调，兼顾昼夜景观；（四）不得在建（构）筑物屋顶设置；（五）不得影响建（构）筑物采光通风以及消防安全；（六）法律、法规规定的其他要求。
清单义务适用
-/
def check_7f7d1a29a307_12 : Rule := ⟨.duty, "设置招牌应当遵守以下规定：", ["一店一匾，一楼一品", "名称与营业证照、注册商标相符", "与建（构）筑物风格以及周边环境相协调，兼顾昼夜景观", "不得在建（构）筑物屋顶设置", "不得影响建（构）筑物采光通风以及消防安全", "法律、法规规定的其他要求"]⟩
theorem rule_7f7d1a29a307_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f7d1a29a307_12.items[k]? = some s) (a : eligible e s) :
    review check_7f7d1a29a307_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f7d1a29a307_12 e k s h a
example : tests check_7f7d1a29a307_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第二十四条（节选）　对信用状况良好的信用主体，有关部门和单位在法定权限范围内可以采取下列激励措施：（一）在行政管理领域，实施绿色通道、容缺受理、压缩审批时限等便利化措施；（二）在技能培训、图书借阅、公共交通出行、文旅消费等公共服务中提供便利；（三）在评先评优中，同等条件下列为优先选择对象；（四）在信用网站或者相关媒体上宣传推介；（五）法律、法规以及国家规定的其他激励措施。
清单许可适用
-/
def check_a432044acb04_24 : Rule := ⟨.option, "对信用状况良好的信用主体，有关部门和单位在法定权限范围内可以采取下列激励措施：", ["在行政管理领域，实施绿色通道、容缺受理、压缩审批时限等便利化措施", "在技能培训、图书借阅、公共交通出行、文旅消费等公共服务中提供便利", "在评先评优中，同等条件下列为优先选择对象", "在信用网站或者相关媒体上宣传推介", "法律、法规以及国家规定的其他激励措施"]⟩
theorem rule_a432044acb04_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_a432044acb04_24.items[k]? = some s) (a : eligible e s) :
    review check_a432044acb04_24 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a432044acb04_24 e k s h a
example : tests check_a432044acb04_24 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
