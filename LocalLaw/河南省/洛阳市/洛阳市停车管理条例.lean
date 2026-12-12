import Std

/-!
《洛阳市停车管理条例》 · 2024年5月8日通过，2024年5月30日河南省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
对照文本 https://law.nlaw.org/regulations/%E6%B2%B3%E5%8D%97/ff808181905e6a0c0190715897d32743/

第22条第一款第一句（首次备案期限）　从事停车设施经营服务的，应在取得营业执照后十五日内向城市管理部门备案。

适用于首次备案。输入为依法计得的办照至备案日数及备案是否向城市管理部门办理。
-/

namespace LocalLaw.«河南省».«洛阳市».«停车管理»

/- 原文 · 第二十二条（全文）
第二十二条　从事停车设施经营服务的，应当依法办理市场主体登记等相关手续，取得营业执照十五日内向城市管理部门备案。经营者应当对所提交材料真实性和合法性负责。
本条例施行前已经投入使用的公共停车设施，经营者应当在本条例施行之日起三十日内向城市管理部门备案。
备案内容发生变更的，经营者应当在变更之日起三十日内向原备案机关变更备案。停车设施终止营业的，应当告知备案机关，并及时向社会公布。
-/
def timelyInitialFiling (days : Nat) (withUrbanManagement : Bool) : Prop :=
  days ≤ 15 ∧ withUrbanManagement = true

theorem late_initial_filing (days : Nat) (withUrbanManagement : Bool) (late : 15 < days) :
    ¬ timelyInitialFiling days withUrbanManagement := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyInitialFiling 15 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 16 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 15 false := by unfold timelyInitialFiling; decide

end LocalLaw.«河南省».«洛阳市».«停车管理»
