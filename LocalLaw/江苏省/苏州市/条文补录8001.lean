import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第六十条（节选）　除法律、法规另有规定外，街道办事处履行乡村建设相关职能的，适用本条例关于镇人民政府的规定。
另有规定例外核对
-/
def check_c2dd2bc45fb5_60 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，街道办事处履行乡村建设相关职能的，适用本条例关于镇人民政府的规定", .law, [.regulation], false⟩
theorem rule_c2dd2bc45fb5_60 (e : Evidence) :
    review check_c2dd2bc45fb5_60 e = branch check_c2dd2bc45fb5_60 ↔ matched check_c2dd2bc45fb5_60 e :=
  branch_iff check_c2dd2bc45fb5_60 e
example : tests check_c2dd2bc45fb5_60 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十四条（节选）　电子证照与纸质证照、电子档案与纸质档案具有同等法律效力，但是法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_2395f509a9ed_34 : Rule :=
  ⟨"电子证照与纸质证照、电子档案与纸质档案具有同等法律效力，但是", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_2395f509a9ed_34 (e : Evidence) :
    review check_2395f509a9ed_34 e = branch check_2395f509a9ed_34 ↔ matched check_2395f509a9ed_34 e :=
  branch_iff check_2395f509a9ed_34 e
example : tests check_2395f509a9ed_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十六条（节选）　政务服务事项应当按照国家和省有关规定纳入政务服务平台办理，实行一网通办，但是法律、法规另有规定的除外。
另有规定例外核对
-/
def check_2395f509a9ed_36 : Rule :=
  ⟨"政务服务事项应当按照国家和省有关规定纳入政务服务平台办理，实行一网通办，但是", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2395f509a9ed_36 (e : Evidence) :
    review check_2395f509a9ed_36 e = branch check_2395f509a9ed_36 ↔ matched check_2395f509a9ed_36 e :=
  branch_iff check_2395f509a9ed_36 e
example : tests check_2395f509a9ed_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二条（节选）　法律、法规对渔业船舶、渔港水域、城市园林水域等水上交通安全管理另有规定的，从其规定。
另有规定援引核对
-/
def check_633b3e8c3d07_2 : Rule :=
  ⟨"", "法律、法规对渔业船舶、渔港水域、城市园林水域等水上交通安全管理另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_633b3e8c3d07_2 (e : Evidence) :
    review check_633b3e8c3d07_2 e = branch check_633b3e8c3d07_2 ↔ matched check_633b3e8c3d07_2 e :=
  branch_iff check_633b3e8c3d07_2 e
example : tests check_633b3e8c3d07_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二条（节选）　法律、法规对森林、湿地、自然保护区、风景名胜区、苏州园林、古树名木等另有规定的，适用其规定。
另有规定援引核对
-/
def check_9df9532956e3_2 : Rule :=
  ⟨"", "法律、法规对森林、湿地、自然保护区、风景名胜区、苏州园林、古树名木等另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_9df9532956e3_2 (e : Evidence) :
    review check_9df9532956e3_2 e = branch check_9df9532956e3_2 ↔ matched check_9df9532956e3_2 e :=
  branch_iff check_9df9532956e3_2 e
example : tests check_9df9532956e3_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十四条（节选）　法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_d4fabcc0b2f3_64 : Rule :=
  ⟨"", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_d4fabcc0b2f3_64 (e : Evidence) :
    review check_d4fabcc0b2f3_64 e = branch check_d4fabcc0b2f3_64 ↔ matched check_d4fabcc0b2f3_64 e :=
  branch_iff check_d4fabcc0b2f3_64 e
example : tests check_d4fabcc0b2f3_64 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十二条（节选）　国家所有的档案，任何组织和个人不得赠送、交换、出售，国家另有规定的除外。
另有规定例外核对
-/
def check_3bcc3d766935_32 : Rule :=
  ⟨"国家所有的档案，任何组织和个人不得赠送、交换、出售，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_3bcc3d766935_32 (e : Evidence) :
    review check_3bcc3d766935_32 e = branch check_3bcc3d766935_32 ↔ matched check_3bcc3d766935_32 e :=
  branch_iff check_3bcc3d766935_32 e
example : tests check_3bcc3d766935_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二条（节选）　法律、法规对终身学习涉及的各级各类教育另有规定的，从其规定。
另有规定援引核对
-/
def check_20e22f94e454_2 : Rule :=
  ⟨"", "法律、法规对终身学习涉及的各级各类教育另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_20e22f94e454_2 (e : Evidence) :
    review check_20e22f94e454_2 e = branch check_20e22f94e454_2 ↔ matched check_20e22f94e454_2 e :=
  branch_iff check_20e22f94e454_2 e
example : tests check_20e22f94e454_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
