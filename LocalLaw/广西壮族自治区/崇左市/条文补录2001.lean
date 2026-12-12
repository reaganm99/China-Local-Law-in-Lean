import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第九条（节选）　农贸市场开办者应当履行下列经营秩序管理责任：（一）对经营区域进行合理布局、划分，实行分区销售；（二）对场内的通风、采光、照明、卫生、给排水、供电、疏散通道等设施设备定期检查维护，确保设施设备完好有效；（三）在市场显著、便捷位置合理设置用于复核的公平秤等计量器具并负责保管、维护和监督检查，督促检查场内经营者配备和使用符合国家规定、与其经营项目相适应的计量器具；（四）发现场内制售假冒伪劣商品、欺行霸市等扰乱市场经营秩序的行为，应当制止并向有关部门报告，协助有关部门依法处理；（五）法律、法规规定的其他经营秩序管理责任。
清单义务适用
-/
def check_c26643a69b90_9 : Rule := ⟨.duty, "农贸市场开办者应当履行下列经营秩序管理责任：", ["对经营区域进行合理布局、划分，实行分区销售", "对场内的通风、采光、照明、卫生、给排水、供电、疏散通道等设施设备定期检查维护，确保设施设备完好有效", "在市场显著、便捷位置合理设置用于复核的公平秤等计量器具并负责保管、维护和监督检查，督促检查场内经营者配备和使用符合国家规定、与其经营项目相适应的计量器具", "发现场内制售假冒伪劣商品、欺行霸市等扰乱市场经营秩序的行为，应当制止并向有关部门报告，协助有关部门依法处理", "法律、法规规定的其他经营秩序管理责任"]⟩
theorem rule_c26643a69b90_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_c26643a69b90_9.items[k]? = some s) (a : eligible e s) :
    review check_c26643a69b90_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c26643a69b90_9 e k s h a
example : tests check_c26643a69b90_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十条（节选）　白头叶猴栖息地范围内禁止以下行为：（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等；（二）擅自攀爬、进入白头叶猴夜宿地；（三）放任或者驱使犬只追赶、伤害白头叶猴；（四）使用无人驾驶航空器等追逐拍摄白头叶猴；（五）故意惊扰、追赶或者投喂白头叶猴；（六）露天焚烧甘蔗叶等秸秆；（七）擅自移动、毁损界碑、界桩、保护标识；（八）在生态廊道上悬挂、张贴标语广告等宣传品；（九）新建、改建、扩建坟墓；（十）法律法规禁止的其他行为。
清单禁止适用
-/
def check_719c4c6a3d9c_20 : Rule := ⟨.prohibition, "白头叶猴栖息地范围内禁止以下行为：", ["砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等", "擅自攀爬、进入白头叶猴夜宿地", "放任或者驱使犬只追赶、伤害白头叶猴", "使用无人驾驶航空器等追逐拍摄白头叶猴", "故意惊扰、追赶或者投喂白头叶猴", "露天焚烧甘蔗叶等秸秆", "擅自移动、毁损界碑、界桩、保护标识", "在生态廊道上悬挂、张贴标语广告等宣传品", "新建、改建、扩建坟墓", "法律法规禁止的其他行为"]⟩
theorem rule_719c4c6a3d9c_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_719c4c6a3d9c_20.items[k]? = some s) (a : eligible e s) :
    review check_719c4c6a3d9c_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_719c4c6a3d9c_20 e k s h a
example : tests check_719c4c6a3d9c_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
