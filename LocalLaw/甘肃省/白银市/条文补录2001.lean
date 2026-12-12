import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第十八条（节选）　申请养犬登记，应当具备下列条件：（一）具有本市户籍或者持有本市居住证；（二）具有完全民事行为能力；（三）法律、法规规定的其他条件。
清单义务适用
-/
def check_c6cc90aee13c_18 : Rule := ⟨.duty, "申请养犬登记，应当具备下列条件：", ["具有本市户籍或者持有本市居住证", "具有完全民事行为能力", "法律、法规规定的其他条件"]⟩
theorem rule_c6cc90aee13c_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_c6cc90aee13c_18.items[k]? = some s) (a : eligible e s) :
    review check_c6cc90aee13c_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c6cc90aee13c_18 e k s h a
example : tests check_c6cc90aee13c_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十六条（节选）　任何单位和个人不得实施下列危及城镇再生水利用设施安全的行为：（一）将再生水管道与饮用水管道或者其他供水管道连接；（二）私装、改装、拆卸、倒装、损坏再生水计量器具；（三）擅自接入、拆卸、移动、占压、操作、改装、损坏再生水利用设施；（四）其他危及城镇再生水利用设施安全的行为。
清单禁止适用
-/
def check_fb37517ae2c8_26 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列危及城镇再生水利用设施安全的行为：", ["将再生水管道与饮用水管道或者其他供水管道连接", "私装、改装、拆卸、倒装、损坏再生水计量器具", "擅自接入、拆卸、移动、占压、操作、改装、损坏再生水利用设施", "其他危及城镇再生水利用设施安全的行为"]⟩
theorem rule_fb37517ae2c8_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_fb37517ae2c8_26.items[k]? = some s) (a : eligible e s) :
    review check_fb37517ae2c8_26 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_fb37517ae2c8_26 e k s h a
example : tests check_fb37517ae2c8_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十九条（节选）　城镇再生水运营单位应当履行以下管理职责：（一）建立再生水生产、输配、检测等全过程管理制度，配备具有相应资质的专业技术人员，落实安全生产责任制；（二）定期对再生水处理设施设备进行维护保养，建立完整的运行维护档案，确保设施设备正常运行和数据真实可以追溯；（三）严格执行国家水质检测标准，做好城镇再生水水质日常检测工作，确保出水水质稳定、安全；（四）配备进出水计量装置，并定期进行校准和维护；（五）法律、法规规定的其他管理职责。
清单义务适用
-/
def check_fb37517ae2c8_29 : Rule := ⟨.duty, "城镇再生水运营单位应当履行以下管理职责：", ["建立再生水生产、输配、检测等全过程管理制度，配备具有相应资质的专业技术人员，落实安全生产责任制", "定期对再生水处理设施设备进行维护保养，建立完整的运行维护档案，确保设施设备正常运行和数据真实可以追溯", "严格执行国家水质检测标准，做好城镇再生水水质日常检测工作，确保出水水质稳定、安全", "配备进出水计量装置，并定期进行校准和维护", "法律、法规规定的其他管理职责"]⟩
theorem rule_fb37517ae2c8_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_fb37517ae2c8_29.items[k]? = some s) (a : eligible e s) :
    review check_fb37517ae2c8_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fb37517ae2c8_29 e k s h a
example : tests check_fb37517ae2c8_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第十二条（节选）　公民应当遵守下列公共卫生和文明行为规范：（一）遵守公共场所“一米线”等规定；（二）公共区域咳嗽、打喷嚏遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；（三）不随地吐痰、便溺；（四）不乱倒垃圾、污水，不乱扔瓜果皮、包装物、纸屑、烟头和口香糖等；（五）不在露天或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物，不在非指定区域焚烧、抛撒丧葬祭奠物品；（六）非禁止吸烟场所吸烟合理避开他人；（七）用餐实行分餐制，使用公筷公勺取餐；（八）不采购、不烹制、不食用野生动物。
清单义务适用
-/
def check_e01d2490cd33_12 : Rule := ⟨.duty, "公民应当遵守下列公共卫生和文明行为规范：", ["遵守公共场所“一米线”等规定", "公共区域咳嗽、打喷嚏遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩", "不随地吐痰、便溺", "不乱倒垃圾、污水，不乱扔瓜果皮、包装物、纸屑、烟头和口香糖等", "不在露天或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物，不在非指定区域焚烧、抛撒丧葬祭奠物品", "非禁止吸烟场所吸烟合理避开他人", "用餐实行分餐制，使用公筷公勺取餐", "不采购、不烹制、不食用野生动物"]⟩
theorem rule_e01d2490cd33_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_e01d2490cd33_12.items[k]? = some s) (a : eligible e s) :
    review check_e01d2490cd33_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e01d2490cd33_12 e k s h a
example : tests check_e01d2490cd33_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
